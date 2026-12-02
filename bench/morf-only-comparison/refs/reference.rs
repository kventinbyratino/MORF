use std::ffi::c_void;
use std::io::{self, Read, Write};
use std::process;

// Linux x86-64 comparison fixture. No external Rust crates or MORF runtime.
// Input: 16 little-endian bytes [n, seed].
// Output: 16 little-endian bytes [signed checksum, elapsed nanoseconds].
// A one-byte ACK is required after output so the caller can inspect VmHWM.

#[repr(C)]
struct Timespec {
    sec: i64,
    nsec: i64,
}

extern "C" {
    fn mmap(
        address: *mut c_void,
        length: usize,
        protection: i32,
        flags: i32,
        descriptor: i32,
        offset: i64,
    ) -> *mut c_void;
    fn munmap(address: *mut c_void, length: usize) -> i32;
    fn clock_gettime(clock: i32, result: *mut Timespec) -> i32;
}

const CLOCK_MONOTONIC: i32 = 1;
const PROT_READ_WRITE: i32 = 1 | 2;
const MAP_PRIVATE_ANONYMOUS: i32 = 2 | 32;

#[inline(never)]
fn scalar_kernel(n: usize, seed: i64) -> i64 {
    let mut state = seed;
    for _ in 0..n {
        state = (state * 48_271) % 2_147_483_647;
    }
    state
}

#[inline(never)]
unsafe fn array_fill(array: *mut i64, n: usize, seed: i64) {
    for index in 0..n {
        array
            .add(index)
            .write(((17 * index as i64 + seed) % 1009) - 504);
    }
}

#[inline(never)]
unsafe fn array_sum(array: *const i64, n: usize) -> i64 {
    let mut total = 0_i64;
    for index in 0..n {
        total += array.add(index).read();
    }
    total
}

fn run() -> Result<(), &'static str> {
    let mut arguments = std::env::args();
    let _program = arguments.next();
    let use_array = match arguments.next().as_deref() {
        Some("scalar") => false,
        Some("array") => true,
        _ => return Err("usage: reference scalar|array"),
    };
    if arguments.next().is_some() {
        return Err("unexpected argument");
    }
    let mut input = [0_u8; 16];
    let stdin = io::stdin();
    let mut stdin_lock = stdin.lock();
    stdin_lock
        .read_exact(&mut input)
        .map_err(|_| "expected sixteen input bytes")?;
    let n = u64::from_le_bytes(input[..8].try_into().unwrap());
    let seed = u64::from_le_bytes(input[8..].try_into().unwrap());
    if n > 1_048_576 || seed == 0 || seed > 65_535 {
        return Err("input outside declared bounds");
    }
    let n = n as usize;
    let seed = seed as i64;
    let mut begin = Timespec { sec: 0, nsec: 0 };
    let mut end = Timespec { sec: 0, nsec: 0 };
    if unsafe { clock_gettime(CLOCK_MONOTONIC, &mut begin) } != 0 {
        return Err("clock_gettime failed");
    }
    let checksum = if !use_array {
        scalar_kernel(n, seed)
    } else if n == 0 {
        0
    } else {
        let bytes = n * std::mem::size_of::<i64>();
        let address = unsafe {
            mmap(
                std::ptr::null_mut(),
                bytes,
                PROT_READ_WRITE,
                MAP_PRIVATE_ANONYMOUS,
                -1,
                0,
            )
        };
        if address == (-1_isize as *mut c_void) {
            return Err("mmap failed");
        }
        // The successful mapping owns n initialized i64 elements after fill.
        // The separate noinline calls preserve the fill and reduction passes.
        let total = unsafe {
            array_fill(address.cast::<i64>(), n, seed);
            array_sum(address.cast::<i64>(), n)
        };
        if unsafe { munmap(address, bytes) } != 0 {
            return Err("munmap failed");
        }
        total
    };
    if unsafe { clock_gettime(CLOCK_MONOTONIC, &mut end) } != 0 {
        return Err("clock_gettime failed");
    }
    let elapsed = (end.sec - begin.sec) * 1_000_000_000 + (end.nsec - begin.nsec);
    if elapsed < 0 {
        return Err("non-monotonic clock result");
    }
    let mut output = [0_u8; 16];
    output[..8].copy_from_slice(&checksum.to_le_bytes());
    output[8..].copy_from_slice(&elapsed.to_le_bytes());
    let stdout = io::stdout();
    let mut stdout_lock = stdout.lock();
    stdout_lock
        .write_all(&output)
        .and_then(|_| stdout_lock.flush())
        .map_err(|_| "output write failed")?;
    let mut ack = [0_u8; 1];
    stdin_lock
        .read_exact(&mut ack)
        .map_err(|_| "expected one ACK byte")?;
    Ok(())
}

fn main() {
    if let Err(message) = run() {
        eprintln!("{message}");
        process::exit(2);
    }
}
