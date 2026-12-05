# gatebench: the benchmark table

`gatebench` produces the bench table of the README on one machine: kernel throughput through the public `kernels` API,
device and render micro-benchmarks, each against the device's peak and against the figures the onegpu-csharp
documentation publishes for the same device. Pure Go standard library; run it from a checkout:

    cd tools/gatebench && go run . -repo ../.. -out /path/to/out -backend vulkan        # Linux, NVIDIA
    cd tools/gatebench && go run . -repo ../.. -out /path/to/out -backend metal         # Apple silicon

Flags worth knowing: `-groups gemm-square,attention` (default all), `-count` (default 6, the least benchstat wants),
`-adapter` (adapter name fragment), `-binary` / `-root-binary` (prebuilt test binaries, for a machine without the
sources' toolchain), `-label indicative`, and for a dry run of the harness itself `-filter <regexp>` with a small
`-count`, `-benchtime 1x` and `-verify-run <regexp>`.

## Method

1. **Device.** The kernels test binary opens the device (`ONEGPU_TEST_BACKEND`, `ONEGPU_TEST_ADAPTER`); the adapter it
   opened is recorded and decides which published figures and which peak apply. Without a GPU the benchmarks skip and
   the run stops: the CPU backend's numbers say nothing about a kernel.
2. **Correctness before timing.** The kernels' own tests (`go test -short`, every family against its float64 CPU
   reference with the tolerances in the kernels documentation) run on the same device first. One failure stops the run
   and nothing is timed. Several benchmarks also check a small product against the reference before their timed loop.
3. **Groups.** The benchmarks run in groups (`reference.json`): square GEMM, GEMM shapes, attention, convolution,
   recurrent, other kernels, device overhead and transfers, render. Each group is meant to finish within 20 minutes
   and is cut and marked if it does not.
4. **A quiet machine.** Before each group the harness waits until the one-minute load average is at most 2 (up to 15
   minutes). A group that had to start anyway is rerun, up to twice. Load is sampled every 5 seconds during the group;
   start, minimum, maximum and end go in the report, with the load before and after the whole run.
5. **Timing.** The benchmarks time whole submissions on the host clock: record, submit, wait for idle, with the work
   repeated within one submission where the benchmark says so; pipelines and bind groups are built before timing.
   Validation layers are off (`ONEGPU_VALIDATION` and Metal's validation variables are removed from the environment).
   Each row runs `-count` times and the table shows the median.
6. **References.** `reference.json` lists each row, how to match its benchmark name, the published figure per device
   where there is one (midpoints where the documentation gives a range), and the device peaks stated in the same
   documentation: RTX 4070 float32 29.2 TFLOP/s and float16/bfloat16 tensor about 58 TFLOP/s dense; Apple M2 3.6
   TFLOP/s. The published figures are GPU-timestamp times on the RTX 4070 and host times on the M2; Go's are host
   times, so very small kernels carry a little submission cost the reference does not.
7. **Output.** `results.md` (the table: row, Go, published, ratio, percent of peak; rows without a published figure;
   the group record), `run.json` (the machine and the load record), `raw/<group>.txt` (the benchmark output, ready for
   `benchstat`; a `.benchstat.txt` is written beside each when `benchstat` is on the path) and `verify.txt`.

A machine record heads the table: device, CPU model, cores, OS, GPU and driver, Go version, date. Timings taken on a
shared machine or before the release run are indicative and should say so (`-label`).

## Adding a row

Add the benchmark to the `kernels` package, add its group filter if no group covers it, and add a row to
`reference.json` with the pattern that matches its benchmark name (the name without the `Benchmark` prefix and the
`-N` suffix), its unit (`gflops`, `us` or `ms`) and the published figure.
