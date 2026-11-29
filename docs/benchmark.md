# Benchmark

<!-- results -->

Measured on arm64 Darwin 25.5.0, best of 10 runs, wall-clock seconds, with 1 worker and with 8.

| spec | distinct states | TLC | Manyan | speedup | TLC (8) | Manyan (8) | speedup |
|---|---:|---:|---:|---:|---:|---:|---:|
| closure | 65536 | 2.18 | 0.48 | 4.5x | 1.00 | 0.12 | 8.2x |
| counters | 823543 | 3.57 | 0.69 | 5.2x | 2.76 | 0.19 | 14.4x |
| liveness | 38880 | 4.32 | 0.15 | 29.6x | 3.08 | 0.07 | 42.5x |
| log | 31501 | 0.71 | 0.05 | 13.8x | 0.63 | 0.02 | 28.9x |
| mutex | 11365 | 0.53 | 0.03 | 17.5x | 0.47 | 0.02 | 27.2x |
| partition | 21147 | 0.95 | 0.17 | 5.6x | 0.76 | 0.05 | 14.8x |
| queue | 183680 | 1.02 | 0.15 | 6.6x | 0.93 | 0.05 | 17.6x |
| recursion | 78125 | 1.23 | 0.22 | 5.6x | 0.92 | 0.06 | 15.2x |
| refinement | 30618 | 0.69 | 0.07 | 10.0x | 0.62 | 0.03 | 24.5x |
| symmetry | 21123 | 1.25 | 0.18 | 6.8x | 0.74 | 0.05 | 14.2x |
