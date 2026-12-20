# Demo

A complete run of `Signal_Transformations.m` on a piecewise test signal.

## Demo program

```matlab
x = @(t) 1.*(t>=0 & t<2 ) + (t-1).*(t>=1 &t<2);
Signal_Transformations(x, [-4,4], 1, 2, 2)
```

| Argument | Value | Meaning |
|---|---|---|
| `x` | see above | `1` on `[0,1)`, `t` on `[1,2)`, `0` elsewhere |
| `[-4,4]` | time span | plotting interval |
| `1` | `shifta` | shift by 1 |
| `2` | `scale_b` | time scaling by 2 |
| `2` | `ampi_scale` | amplitude scaling by 2 |

The same code is in `run_demo.m`. Run it with `>> run_demo`.

## Output: Figure 1 (basic transformations)

![Time shifting, time scaling, time reversal and amplitude scaling](results/time_transformations.png)

## Output: Figure 2 (combined transformation)

`2·x(2t − 1)` in blue and `2·x(−2t − 1)` in magenta, against the original in red.

![Final signal](results/final_signal.png)

## Output: console

![Console output](results/console_output.png)

Plain text version: [`results/console_output.txt`](results/console_output.txt).

| Quantity | Original | Transformed | Transformed + reversed |
|---|---|---|---|
| Area | 2.4995 | 2.4990 | 2.4990 |
| Energy | 3.3318 | 6.6607 | 6.6607 |
| Peak value | 1.9990 at t = 1.999 s | 3.9960 at t = 1.499 s | 3.9960 at t = −1.499 s |

The function returns the energy of the transformed signal (`ans = 6.6607`), which matches the analytical value `A²/b · E_x = (4/2)·3.333 ≈ 6.667`.
