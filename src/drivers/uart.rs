const UART0: usize = 0x1000_0000;

pub fn write_byte(b: u8) {
    unsafe {
        core::ptr::write_volatile(UART0 as *mut u8, b);
    }
}

pub fn write_str(s: &str) {
    for b in s.bytes() {
        write_byte(b);
    }
}
