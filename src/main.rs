#![no_std]
#![no_main]

mod arch;
mod drivers;

use drivers::uart;
use core::panic::PanicInfo;

#[panic_handler]
fn panic(_: &PanicInfo) -> ! {
    loop {}
}

#[no_mangle]
pub extern "C" fn rust_entry() -> ! {
    uart::write_str("COHERENCE OK\n");

    loop {
        unsafe { core::arch::asm!("wfi"); }
    }
}
