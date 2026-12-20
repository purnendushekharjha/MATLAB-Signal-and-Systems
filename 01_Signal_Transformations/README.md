# Signal Transformations in MATLAB

Visualising time shifting, time scaling, time reversal and amplitude scaling of a continuous-time signal, and measuring how these transformations change the signal's area, energy and peak.

## 1. Objective

To investigate how the basic transformations of the independent variable (time) and of the amplitude affect a signal:

- time shifting (delay / advance)
- time scaling (expansion / compression)
- time reversal
- amplitude scaling
- a combined transformation `y(t) = A·x(b·t − t0)` and its time-reversed version

The program also reports the area under the curve, the energy and the peak value of the original and transformed signals.

## 2. Theory

For a signal `x(t)`:

| Operation | Expression | Effect |
|---|---|---|
| Right shift (delay) | `x(t − t0)`, `t0 > 0` | Graph moves right by `t0` |
| Left shift (advance) | `x(t + t0)` | Graph moves left by `t0` |
| Compression | `x(b·t)`, `b > 1` | Graph shrinks in time by factor `b` |
| Expansion | `x(t / b)`, `b > 1` | Graph stretches in time by factor `b` |
| Time reversal | `x(−t)` | Mirror image about `t = 0` |
| Amplitude scaling | `A·x(t)` | Height multiplied by `A` |
| Combined | `A·x(b·t − t0)` | Scaled first, then shifted by `t0/b` |
| Combined + reversed | `A·x(−b·t − t0)` | Mirrored version of the above |

Note that in `x(b·t − t0)` the shift in time is `t0/b`, not `t0`, because the argument is `b·(t − t0/b)`.

**Area under the curve:** `∫ x(t) dt`

**Energy:** `E = ∫ |x(t)|² dt`

For `y(t) = A·x(b·t − t0)`:

```
E_y = (A² / |b|) · E_x
```

**Test signal used here**

```
x(t) = 1   for 0 ≤ t < 1
       t   for 1 ≤ t < 2
       0   otherwise
```

Analytical values: area = 1 + 1.5 = **2.5**, energy `E_x = 1 + ∫₁² t² dt = 1 + 7/3 ≈ 3.333`.
With `A = 2`, `b = 2`: `E_y = (4/2)·3.333 ≈ 6.667`.

## 3. Methodology

`Signal_Transformations.m` is a function that takes any vectorised signal as a function handle:

```matlab
energy = Signal_Transformations(Sig, T_span, shifta, scale_b, ampi_scale)
```

1. A common time grid `t = T_span(1):1e-3:T_span(2)` is created.
2. Each transformation is computed by evaluating `Sig` at a modified time argument (e.g. `Sig(t - shifta)`).
3. Figure 1 shows four subplots: time shifting, time scaling, time reversal and amplitude scaling.
4. Figure 2 shows the original, the combined transformed signal and the combined transformed + reversed signal.
5. Area is computed with `trapz(t, y)`, energy with `trapz(t, abs(y).^2)`. Passing `t` to `trapz` is required, otherwise the result is a plain sum of samples and is off by a factor of `1/dt = 1000`.
6. Peak values and the times at which they occur are printed.

`run_demo.m` defines the test signal and calls the function with `shifta = 1`, `scale_b = 2`, `ampi_scale = 2`, `T_span = [-4 4]`.

## 4. Results

### Time shifting, scaling, reversal and amplitude scaling

![Basic transformations](results/time_transformations.png)

### Combined transformation

![Final signal](results/final_signal.png)

The combined signal `2·x(2t − 1)` is non-zero on `0.5 ≤ t < 1.5` (the signal is compressed by 2, then moved right by `t0/b = 0.5`) and peaks at 4. The reversed signal `2·x(−2t − 1)` is non-zero on `−1.5 < t ≤ −0.5`.

### Numerical output

Console output from the first version of the program (`results/console_output.png`, text in `results/console_output_original.txt`):

![Console output](results/console_output.png)

These values were sums of samples, not true integrals. The current version of the code gives (see `results/console_output.txt`):

| Quantity | Original | Transformed | Transformed + reversed |
|---|---|---|---|
| Area | 2.4995 | 2.4990 | 2.4990 |
| Energy | 3.3318 | 6.6607 | 6.6607 |
| Peak value | 1.999 at t = 1.999 | 3.996 at t = 1.499 | 3.996 at t = −1.499 |

### Observations

- Shifting only moves the signal; area, energy and peak do not change.
- Time reversal mirrors the signal about `t = 0`; area and energy are unchanged.
- Expanding by 2 stretches the signal to twice the width (it ends at t = 4); compressing halves the width.
- Amplitude scaling by 2 doubles the height and multiplies energy by 4.
- Time scaling by `b` divides energy by `b`; combined with amplitude scaling, `E_y = A²/b · E_x`, which matches the numerical 6.66 ≈ 6.667.
- The area is unchanged in the combined case only because `A/b = 1` here; this is a coincidence of the chosen parameters and is why energy (not area) is the right measure.
- Reported peaks are 1.999 and 3.996 rather than 2 and 4 because the signal is defined as `t < 2` and the grid step is 1 ms.

## 5. Conclusion

Time shifts and reversals preserve a signal's energy, time scaling by `b` divides it by `|b|`, and amplitude scaling by `A` multiplies it by `A²`. The numerical results from `trapz` agree with the analytical prediction `E_y = (A²/|b|)·E_x` to within the 1 ms sampling error. The script works for any vectorised signal handle, so other test signals can be dropped in.

## 6. How to run

**Requirements**

- MATLAB R2016b or newer (the script uses `trapz`, `subplot`, `legend`, `ylim` and double-quoted strings; no toolboxes needed). Also runs in GNU Octave with minor output differences.
- No toolboxes required.

**Run**

```matlab
>> run_demo
```

or call the function directly with your own signal:

```matlab
Sig = @(t) 1.*(t>=0 & t<1) + t.*(t>=1 & t<2);
E = Signal_Transformations(Sig, [-4 4], 1, 2, 2);
```

`Sig` must be vectorised (use `.*`, `./`, `.^` and logical masks, not `if` statements).

## Repository layout

```
.
├── Signal_Transformations.m
├── run_demo.m
├── README.md
└── results/
    ├── time_transformations.png
    ├── final_signal.png
    ├── console_output.png
    ├── console_output.txt
    └── console_output_original.txt
```
