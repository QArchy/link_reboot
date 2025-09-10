# link\_reboot

Compact watchdog-style module that asserts `reboot` when the input `link` is down for a configured interval and keeps `reboot` asserted for a configured hold time.

## Purpose

Detects link loss and triggers a reboot window. Useful for link supervision in FPGA designs where an external controller must be forced to restart when the link stays down.

## Files

* `link_reboot.v`  - DUT (module shown below).
* `tb_top.v`       - simple testbench that drives `link` with randomized up/down times and instantiates the DUT.

## Features

* Parameterizable clock frequency `CLK_HZ`.
* Separate `WAIT_LINKUP_TIME` and `REBOOT_HOLD_TIME` in microseconds.
* Optional simple 4-bit CDC (clock-domain crossing) on the `link` signal via `CDC_FOR_LINK_SIG`.

## Module interface

```verilog
module link_reboot #(
    parameter CLK_HZ = 150_000_000.0,
    parameter WAIT_LINKUP_TIME = 1.0,   // microseconds
    parameter REBOOT_HOLD_TIME = 1.0,   // microseconds
    parameter CDC_FOR_LINK_SIG = 1
) (
    input  clk,
    input  rst,
    input  link,
    output reboot
);
```

### Parameters

* `CLK_HZ` frequency in Hz. Can be real.
* `WAIT_LINKUP_TIME` time to wait for `link`up (us) (`REBOOT_HOLD_TIME` is part of WAIT_LINKUP_TIME).
* `REBOOT_HOLD_TIME` time to hold `reboot` asserted once the counter enters the reboot window (us).
* `CDC_FOR_LINK_SIG` when nonzero a 4-bit shift register is used to sample `link` (simple CDC).

### Ports

* `clk` clock.
* `rst` synchronous asynchronous reset (active high) used by the implementation.
* `link` raw link input.
* `reboot` output asserted while reboot window is active.

## Behavior summary

* When `link` is asserted the internal counter is idle and `cnt_en` is 0.
* When `link` goes low the module enables the counter `cnt_en` and increments `cnt` each clock.
* While `cnt` < `reb` the `reboot` output is asserted.
* When `cnt` saturates (all bits 1) `cnt_en` is cleared and counting stops.

`reb` is an internal mask with its lower `WAIT_REBT_WIDTH` bits set. Counter widths are computed using `$clog2` from parameterized time windows.

## Timing calculations (how to compute expected cycles)

Use this formula to compute expected cycles for a given parameter set:

```
expected_cycles = integer(REBOOT_HOLD_TIME_us / 1_000_000 * CLK_HZ )
```

Example with defaults: `REBOOT_HOLD_TIME = 10.0 us` and `CLK_HZ = 150e6` -> `expected_reboot_cycles = 1500`.

## Testbench (`tb_top.v`)

* Generates a `clk` from `CLK_HZ`.
* Drives `link` as a pseudo-random toggling signal. `link` up/down times are randomly chosen between `MIN_US` and `MAX_US` (tb parameters). The testbench inverts `link` after waiting `cycles` computed from those microseconds.
* Instantiates `link_reboot` with the TB copies of the DUT parameters.

### Notes about the testbench

* The TB ties the effective `link` to `reboot ? 1'b0 : link_rand` so that when `reboot` is asserted the observed `link` seen by the DUT becomes 0. This models a forced link-down while reboot is asserted.
* The TB computes cycle counts as `(rand_us * CLK_HZ) / 1_000_000`.