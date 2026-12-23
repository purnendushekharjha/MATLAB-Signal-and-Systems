# Stability Analysis of Discrete and Continuous-Time Systems (MATLAB)

## 1. Objective
To investigate how pole location determines the stability and time response of:
- a first-order discrete-time system, as the coefficient `a` varies
- a second-order continuous-time system, as the damping coefficient `c` varies

## 2. Theory
**Discrete-time system**

$$y[n] + a\,y[n-1] = x[n], \qquad H(z) = \frac{1}{1 + a z^{-1}}$$

There is one pole at $z = -a$. A causal system is BIBO stable only if every pole lies inside the unit circle, so here $|a| < 1$.

**Continuous-time system**

$$y''(t) + c\,y'(t) + 4y(t) = 4x(t), \qquad H(s) = \frac{4}{s^2 + cs + 4}$$

The poles are $s = \dfrac{-c \pm \sqrt{c^2 - 16}}{2}$. A causal system is BIBO stable only if every pole has a negative real part, so here $c > 0$.

The natural frequency is $\omega_n = 2$ rad/s and the damping ratio is $\zeta = c/4$.

## 3. Methodology
`System_Stability(Dsignal, Csignal, a, c)`:
1. Filters the discrete input with `filter` for each value of `a`.
2. Finds the pole with `roots` and marks the system UNSTABLE if $|p| \ge 1$.
3. Builds each continuous system with `tf` and simulates it with `lsim` (1 ms time step).
4. Finds the poles with `pole` and marks the system UNSTABLE if $\mathrm{Re}(p) \ge 0$.
5. Plots the responses and returns a string array (row 1: discrete, row 2: continuous).

Test values: `a = [-0.5 0.95 -1 -1.05]`, `c = [4 1 0 -0.5]`, with impulse and step inputs.

## 4. Results

| a | Pole z | Behaviour | Result |
|---|---|---|---|
| -0.5 | 0.5 | Fast monotonic settling | STABLE |
| 0.95 | -0.95 | Slowly decaying oscillation | STABLE |
| -1 | 1 | On the unit circle | UNSTABLE (marginal) |
| -1.05 | 1.05 | Exponential growth | UNSTABLE |

| c | Poles s | Behaviour | Result |
|---|---|---|---|
| 4 | -2, -2 | Critically damped | STABLE |
| 1 | -0.5 ± j1.94 | Underdamped | STABLE |
| 0 | ± j2 | Sustained oscillation | UNSTABLE (marginal) |
| -0.5 | 0.25 ± j1.98 | Growing oscillation | UNSTABLE |

### Discrete-time, impulse input
![Discrete impulse response](images/discrete_impulse.png)

The response is $(-a)^n$. It decays for $|a|<1$, stays constant for $a=-1$ and grows for $a=-1.05$.

### Discrete-time, step input
![Discrete step response](images/discrete_step.png)

For `a = -0.5` the output settles at 2, and for `a = 0.95` it oscillates towards about 0.51. For `a = -1` it grows linearly, and for `a = -1.05` it grows exponentially.

### Continuous-time, impulse input
![Continuous impulse response](images/continuous_impulse.png)

The stable cases decay to zero. `c = 0` oscillates without decaying and `c = -0.5` diverges.

### Continuous-time, step input
![Continuous step response](images/continuous_step.png)

`c = 4` reaches 1 without overshoot, while `c = 1` overshoots to about 1.44. `c = 0` oscillates between 0 and 2.

### Console output
![Console output](images/console_output.png)

Both runs give the same classification.

## 5. Conclusion
- Stability is a property of the system, not of the input: impulse and step tests give the same classification.
- Discrete systems need poles inside the unit circle; continuous systems need poles in the left half-plane.
- A bounded plot does not prove stability. With `a = -1` or `c = 0` the impulse response stays bounded, but a suitable bounded input (a step for `a = -1`, `sin(2t)` for `c = 0`) makes the output grow without limit.

## 6. How to run
**Requirements:** MATLAB R2017a or later, and the Control System Toolbox (`tf`, `pole`, `lsim`).

Put `System_Stability.m` in your current folder, then run:

```matlab
a = [-0.5 0.95 -1 -1.05];
c = [4 1 0 -0.5];

% Step input
S1 = System_Stability(ones(1,21), ones(1,20001), a, c);

% Impulse input (continuous pulse: height 1000, width 1 ms, area 1)
S2 = System_Stability([1 zeros(1,20)], [1000 zeros(1,20000)], a, c);
```

**Limitations:** `a` and `c` must be the same length, with at most four values each (2×2 subplot layout).
