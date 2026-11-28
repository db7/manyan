# Benchmark

<!-- results -->

Measured on arm64 Darwin 25.5.0, best of 10 runs, wall-clock seconds, with 1 worker and with 8.

| spec | distinct states | TLC | Manyan | speedup | TLC (8) | Manyan (8) | speedup |
|---|---:|---:|---:|---:|---:|---:|---:|
| closure | 65536 | 2.19 | 0.48 | 4.6x | 0.97 | 0.11 | 8.8x |
| counters | 823543 | 3.49 | 0.68 | 5.1x | 2.73 | 0.19 | 14.4x |
| liveness | 38880 | 4.33 | 0.15 | 29.0x | 2.98 | 0.07 | 40.1x |
| log | 31501 | 0.66 | 0.05 | 12.6x | 0.58 | 0.02 | 25.3x |
| mutex | 11365 | 0.48 | 0.03 | 16.2x | 0.43 | 0.02 | 24.9x |
| partition | 21147 | 0.92 | 0.17 | 5.3x | 0.66 | 0.05 | 12.2x |
| queue | 183680 | 0.97 | 0.16 | 6.0x | 0.84 | 0.06 | 14.1x |
| recursion | 78125 | 1.22 | 0.23 | 5.4x | 0.84 | 0.07 | 12.6x |
| refinement | 30618 | 0.64 | 0.07 | 9.1x | 0.55 | 0.02 | 22.5x |
| symmetry | 21123 | 1.23 | 0.19 | 6.6x | 0.72 | 0.05 | 14.0x |
