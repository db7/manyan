# Benchmark

<!-- results -->

Measured on arm64 Darwin 25.5.0, best of 10 runs, wall-clock seconds, with 1 worker and with 8.

| spec | distinct states | TLC | Manyan | speedup | TLC (8) | Manyan (8) | speedup |
|---|---:|---:|---:|---:|---:|---:|---:|
| closure | 65536 | 2.18 | 0.48 | 4.5x | 0.97 | 0.11 | 8.8x |
| counters | 823543 | 3.56 | 0.69 | 5.2x | 2.86 | 0.19 | 15.3x |
| liveness | 38880 | 4.48 | 0.15 | 30.5x | 3.09 | 0.07 | 41.8x |
| log | 31501 | 0.65 | 0.05 | 12.9x | 0.57 | 0.02 | 26.2x |
| mutex | 11365 | 0.47 | 0.03 | 16.7x | 0.43 | 0.02 | 24.9x |
| partition | 21147 | 0.91 | 0.17 | 5.3x | 0.67 | 0.05 | 13.0x |
| queue | 183680 | 0.96 | 0.16 | 6.1x | 0.85 | 0.06 | 14.9x |
| recursion | 78125 | 1.22 | 0.23 | 5.4x | 0.85 | 0.06 | 13.8x |
| refinement | 30618 | 0.66 | 0.07 | 9.7x | 0.56 | 0.03 | 22.5x |
| symmetry | 21123 | 1.26 | 0.19 | 6.8x | 0.71 | 0.05 | 13.7x |
