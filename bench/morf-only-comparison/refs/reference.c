#define _GNU_SOURCE
#include <errno.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

/*
 * Linux x86-64 comparison fixture; no MORF runtime is linked here.
 * Input: 16 little-endian bytes [n, seed].
 * Output: 16 little-endian bytes [signed checksum, elapsed nanoseconds].
 * After publishing output, wait for one byte of operator ACK before exit.
 * Only allocation, kernel work and deallocation are inside the measured span.
 */

static int read_full(int fd, void *buffer, size_t count) {
    unsigned char *cursor = buffer;
    while (count != 0) {
        ssize_t got = read(fd, cursor, count);
        if (got < 0 && errno == EINTR) continue;
        if (got <= 0) return -1;
        cursor += (size_t)got;
        count -= (size_t)got;
    }
    return 0;
}

static int write_full(int fd, const void *buffer, size_t count) {
    const unsigned char *cursor = buffer;
    while (count != 0) {
        ssize_t sent = write(fd, cursor, count);
        if (sent < 0 && errno == EINTR) continue;
        if (sent <= 0) return -1;
        cursor += (size_t)sent;
        count -= (size_t)sent;
    }
    return 0;
}

static uint64_t load_u64_le(const unsigned char *input) {
    uint64_t value = 0;
    for (unsigned index = 0; index != 8; ++index)
        value |= (uint64_t)input[index] << (8 * index);
    return value;
}

static void store_i64_le(unsigned char *output, int64_t value) {
    uint64_t bits = (uint64_t)value;
    for (unsigned index = 0; index != 8; ++index)
        output[index] = (unsigned char)(bits >> (8 * index));
}

__attribute__((noinline))
int64_t scalar_kernel(uint64_t n, int64_t seed) {
    int64_t state = seed;
    for (uint64_t index = 0; index != n; ++index)
        state = (state * INT64_C(48271)) % INT64_C(2147483647);
    return state;
}

__attribute__((noinline))
void array_fill(int64_t *array, uint64_t n, int64_t seed) {
    for (uint64_t index = 0; index != n; ++index)
        array[index] = ((INT64_C(17) * (int64_t)index + seed) % INT64_C(1009)) - INT64_C(504);
}

__attribute__((noinline))
int64_t array_sum(const int64_t *array, uint64_t n) {
    int64_t total = 0;
    for (uint64_t index = 0; index != n; ++index)
        total += array[index];
    return total;
}

int main(int argc, char **argv) {
    int use_array;
    if (argc != 2) {
        fputs("usage: reference scalar|array\n", stderr);
        return 2;
    }
    if (strcmp(argv[1], "scalar") == 0) use_array = 0;
    else if (strcmp(argv[1], "array") == 0) use_array = 1;
    else {
        fputs("unknown kernel\n", stderr);
        return 2;
    }

    unsigned char input[16], output[16], ack;
    if (read_full(STDIN_FILENO, input, sizeof input) != 0) {
        fputs("expected sixteen input bytes\n", stderr);
        return 3;
    }
    uint64_t n = load_u64_le(input);
    uint64_t unsigned_seed = load_u64_le(input + 8);
    if (n > UINT64_C(1048576) || unsigned_seed < 1 || unsigned_seed > UINT64_C(65535)) {
        fputs("input outside declared bounds\n", stderr);
        return 2;
    }
    int64_t seed = (int64_t)unsigned_seed;
    struct timespec begin, end;
    if (clock_gettime(CLOCK_MONOTONIC, &begin) != 0) {
        perror("clock_gettime");
        return 4;
    }
    int64_t checksum;
    if (!use_array) {
        checksum = scalar_kernel(n, seed);
    } else if (n == 0) {
        checksum = 0;
    } else {
        size_t bytes = (size_t)n * sizeof(int64_t);
        int64_t *array = mmap(NULL, bytes, PROT_READ | PROT_WRITE,
                             MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
        if (array == MAP_FAILED) {
            perror("mmap");
            return 4;
        }
        array_fill(array, n, seed);
        checksum = array_sum(array, n);
        if (munmap(array, bytes) != 0) {
            perror("munmap");
            return 4;
        }
    }
    if (clock_gettime(CLOCK_MONOTONIC, &end) != 0) {
        perror("clock_gettime");
        return 4;
    }
    int64_t elapsed = ((int64_t)end.tv_sec - (int64_t)begin.tv_sec) * INT64_C(1000000000)
                    + ((int64_t)end.tv_nsec - (int64_t)begin.tv_nsec);
    if (elapsed < 0) {
        fputs("non-monotonic clock result\n", stderr);
        return 4;
    }
    store_i64_le(output, checksum);
    store_i64_le(output + 8, elapsed);
    if (write_full(STDOUT_FILENO, output, sizeof output) != 0) {
        fputs("output write failed\n", stderr);
        return 3;
    }
    if (read_full(STDIN_FILENO, &ack, 1) != 0) {
        fputs("expected one ACK byte\n", stderr);
        return 3;
    }
    return 0;
}
