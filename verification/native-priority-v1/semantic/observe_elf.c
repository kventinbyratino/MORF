#define _GNU_SOURCE
#include <elf.h>
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <limits.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/personality.h>
#include <sys/stat.h>
#include <unistd.h>

/* Independent test loader/observer for canonical MORF standalone ELF images.
 * It never emits, patches, or rewrites machine code. A normal invocation maps
 * two existing PT_LOAD segments, applies their permissions, supplies two words
 * in the image's owned arena, and calls the existing System-V native body.
 * Run this observer in a fresh process with an external timeout.
 */

#ifndef MAP_FIXED_NOREPLACE
#define MAP_FIXED_NOREPLACE 0x100000
#endif

static void fail(const char *message) {
    fprintf(stderr, "observe_elf: %s\n", message);
    exit(2);
}

static uint64_t unsigned_number(const char *text) {
    char *end = NULL;
    errno = 0;
    if (*text == '-' || *text == '\0') fail("invalid unsigned integer");
    unsigned long long value = strtoull(text, &end, 10);
    if (errno || *end) fail("invalid unsigned integer");
    return (uint64_t)value;
}

static int64_t signed_number(const char *text) {
    char *end = NULL;
    errno = 0;
    if (*text == '\0') fail("invalid signed integer");
    long long value = strtoll(text, &end, 10);
    if (errno || *end) fail("invalid signed integer");
    return (int64_t)value;
}

static size_t rounded_size(uint64_t bytes, size_t page) {
    if (bytes == 0 || bytes > UINT64_C(16777216) || bytes > SIZE_MAX - page + 1)
        fail("invalid mapping size");
    return ((size_t)bytes + page - 1) & ~(page - 1);
}

int main(int argc, char **argv) {
    if (argc != 5) fail("usage: observe_elf ELF FUEL X Y");
    uint64_t fuel = unsigned_number(argv[2]);
    if (fuel > (UINT64_C(1) << 62)) fail("fuel exceeds native profile");
    int64_t operands[4] = {signed_number(argv[3]), signed_number(argv[4]), 0, 0};
    int traits = personality(0xffffffffUL);
    if (traits == -1 || (traits & READ_IMPLIES_EXEC))
        fail("cannot enforce non-executable writable data");
    long page_raw = sysconf(_SC_PAGESIZE);
    if (page_raw != 4096) fail("requires canonical 4096-byte page layout");
    size_t page = (size_t)page_raw;

    int fd = open(argv[1], O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
    if (fd < 0) fail("cannot open ELF");
    struct stat status;
    if (fstat(fd, &status) || !S_ISREG(status.st_mode) ||
        status.st_size < (off_t)sizeof(Elf64_Ehdr) ||
        status.st_size > (off_t)UINT64_C(16777216)) fail("invalid ELF file size/type");
    size_t size = (size_t)status.st_size;
    unsigned char *file = malloc(size);
    if (!file) fail("file allocation failed");
    for (size_t done = 0; done < size;) {
        ssize_t got = read(fd, file + done, size - done);
        if (got < 0 && errno == EINTR) continue;
        if (got <= 0) fail("incomplete ELF read");
        done += (size_t)got;
    }
    if (close(fd)) fail("close failed");

    Elf64_Ehdr header;
    memcpy(&header, file, sizeof header);
    if (memcmp(header.e_ident, ELFMAG, SELFMAG) ||
        header.e_ident[EI_CLASS] != ELFCLASS64 ||
        header.e_ident[EI_DATA] != ELFDATA2LSB ||
        header.e_ident[EI_VERSION] != EV_CURRENT ||
        header.e_type != ET_EXEC || header.e_machine != EM_X86_64 ||
        header.e_version != EV_CURRENT || header.e_entry != UINT64_C(0x400100) ||
        header.e_phnum != 3 || header.e_phentsize != sizeof(Elf64_Phdr) ||
        header.e_phoff > size ||
        (size_t)header.e_phnum > (size - (size_t)header.e_phoff) / sizeof(Elf64_Phdr))
        fail("not a canonical MORF ELF header");

    Elf64_Phdr segments[2];
    size_t load_count = 0;
    int stack_seen = 0;
    for (size_t index = 0; index < header.e_phnum; index++) {
        Elf64_Phdr entry;
        memcpy(&entry, file + header.e_phoff + index * sizeof entry, sizeof entry);
        if (entry.p_type == PT_GNU_STACK) {
            if (stack_seen++ || entry.p_flags != (PF_R | PF_W))
                fail("invalid stack permissions");
            continue;
        }
        if (entry.p_type != PT_LOAD || load_count >= 2 ||
            entry.p_offset > size || entry.p_filesz > size - entry.p_offset ||
            entry.p_filesz > entry.p_memsz || entry.p_align != page ||
            entry.p_offset % page || entry.p_vaddr % page ||
            entry.p_paddr != entry.p_vaddr)
            fail("invalid segment dimensions");
        (void)rounded_size(entry.p_memsz, page);
        segments[load_count++] = entry;
    }
    if (load_count != 2 || stack_seen != 1 ||
        segments[0].p_vaddr != UINT64_C(0x400000) ||
        segments[0].p_offset != 0 || segments[0].p_flags != (PF_R | PF_X) ||
        segments[0].p_filesz <= UINT64_C(0x1020) ||
        segments[1].p_vaddr != UINT64_C(0x20000000) ||
        segments[1].p_flags != (PF_R | PF_W) ||
        segments[1].p_memsz != UINT64_C(0x1000000) ||
        segments[1].p_filesz < UINT64_C(0x80010))
        fail("unexpected canonical segment layout");

    void *maps[2];
    size_t mapped_sizes[2];
    for (size_t index = 0; index < 2; index++) {
        Elf64_Phdr *segment = &segments[index];
        mapped_sizes[index] = rounded_size(segment->p_memsz, page);
        void *requested = (void *)(uintptr_t)segment->p_vaddr;
        maps[index] = mmap(requested, mapped_sizes[index], PROT_READ | PROT_WRITE,
                           MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0);
        if (maps[index] == MAP_FAILED || maps[index] != requested)
            fail("canonical address unavailable");
        memcpy(maps[index], file + segment->p_offset, segment->p_filesz);
        int protection = PROT_READ | (segment->p_flags & PF_X ? PROT_EXEC : PROT_WRITE);
        if (mprotect(maps[index], mapped_sizes[index], protection))
            fail("cannot set declared segment permissions");
    }
    free(file);

    uint64_t *context = maps[1];
    if (context[0] != UINT64_C(0x20080000) ||
        context[1] < UINT64_C(0x401000) ||
        context[1] >= segments[0].p_vaddr + segments[0].p_filesz ||
        context[12] != UINT64_C(0x20000100)) fail("unexpected Context ABI");
    uint64_t *array_header = (uint64_t *)(uintptr_t)context[12];
    if (array_header[0] != UINT64_C(0x20000200) || array_header[1] != 6)
        fail("unexpected scratch-array ABI");
    int64_t *slots = (int64_t *)(uintptr_t)context[0];
    if (slots[0] != INT64_C(0x20000200) || slots[1] != INT64_C(0x20080000))
        fail("unexpected initial scalar slots");
    context[2] = fuel;
    memcpy((void *)(uintptr_t)UINT64_C(0x20100000), operands, sizeof operands);

    int64_t (*entry)(void *) = (int64_t (*)(void *))(uintptr_t)UINT64_C(0x401000);
    int64_t result = entry(context);
    memcpy(operands, (void *)(uintptr_t)UINT64_C(0x20100000), sizeof operands);
    printf("{\"result\":%" PRId64 ",\"fuel_remaining\":%" PRIu64
           ",\"executed\":%" PRIu64 ",\"fault_pc\":%" PRIu64
           ",\"fault_kind\":%" PRIu64 ",\"arena2\":%" PRId64
           ",\"arena3\":%" PRId64 ",\"pid\":%ld}\n",
           result, context[2], context[3], context[8], context[9],
           operands[2], operands[3], (long)getpid());

    for (size_t index = 0; index < 2; index++)
        if (munmap(maps[index], mapped_sizes[index])) fail("munmap failed");
    return 0;
}
