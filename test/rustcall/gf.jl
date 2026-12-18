module test_rustcall_gf

using Test
using RustCall

# from RustCall.jl/README.md

rust"""
#[julia]
fn add(a: i32, b: i32) -> i32 {
    a + b
}
"""

@test add(10, 20) == 30

rust"""
#[julia]
fn test_func_nothing() {
}
"""

@test test_func_nothing() === nothing

rust"""
#[julia]
fn test_func_int() -> i64 {
    0
}
"""

@test test_func_int() == 0

# C-ABI style

rust"""
#[no_mangle]
pub extern "C" fn multiply(a: i32, b: i32) -> i32 {
    a * b
}
"""

@test @rust(multiply(Int32(6), Int32(7))::Int32) == 42

end # module test_rustcall_gf
