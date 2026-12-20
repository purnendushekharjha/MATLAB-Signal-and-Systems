function energy = Signal_Transformations(Sig, T_span, shifta, scale_b, ampi_scale)
% SIGNAL_TRANSFORMATIONS  Apply and plot basic transformations of a signal.
%   energy = Signal_Transformations(Sig, T_span, shifta, scale_b, ampi_scale)
%
%   Sig         function handle, must be vectorised (accepts a time vector)
%   T_span      [t_start t_end] plotting interval
%   shifta      time shift
%   scale_b     time-scaling factor (> 0)
%   ampi_scale  amplitude-scaling factor
%
%   Returns the energy of the combined transformed signal
%   ampi_scale * Sig(scale_b*t - shifta).

dt = 1e-3;
t  = T_span(1):dt:T_span(2);                    % common time grid
y  = Sig(t);
y1 = Sig(t - shifta);                           % shift right by shifta
y2 = Sig(t + shifta);                           % shift left by shifta
y3 = Sig(t / scale_b);                          % expanded by scale_b
y4 = Sig(t * scale_b);                          % compressed by scale_b
y5 = ampi_scale * Sig(t);                       % amplitude scaling
y6 = Sig(-t);                                   % time reversal
Yfinal   = ampi_scale * Sig( scale_b*t - shifta);   % scaled then shifted
RevYfinal = ampi_scale * Sig(-scale_b*t - shifta);  % scaled, shifted, reversed

ymax = 1.1 * max([y, y5, Yfinal, RevYfinal]);   % y-limit adapts to the data

figure(1);
subplot(2,2,1); plot(t,y,'r', t,y1,'b', t,y2,'m', 'LineWidth',1.5);
title("TIME SHIFTING");
legend("SIGNAL","RIGHT SHIFTED","LEFT SHIFTED",'NorthEast');
ylim([0 ymax]); xlabel('time(t)'); ylabel('signal');

subplot(2,2,2); plot(t,y,'r', t,y3,'b', t,y4,'m', 'LineWidth',1.5);
title("TIME SCALING");
legend("SIGNAL","EXPANDED","COMPRESSED",'NorthEast');
ylim([0 ymax]); xlabel('time(t)'); ylabel('signal');

subplot(2,2,3); plot(t,y,'r', t,y6,'b', 'LineWidth',1.5);
title("TIME REVERSAL");
legend("SIGNAL","REVERSED",'NorthEast');
ylim([0 ymax]); xlabel('time(t)'); ylabel('signal');

subplot(2,2,4); plot(t,y,'r', t,y5,'b', 'LineWidth',1.5);
title("AMPLITUDE SCALING");
legend("SIGNAL","AMPLITUDE SCALED",'NorthEast');
ylim([0 ymax]); xlabel('time(t)'); ylabel('signal');

figure(2);
plot(t,y,'r', t,Yfinal,'b', t,RevYfinal,'m', 'LineWidth',1.5);
title("FINAL SIGNAL");
legend("SIGNAL","FINAL SIGNAL","FINAL REVERSED SIGNAL",'NorthEast');
ylim([0 ymax]); xlabel('time(t)'); ylabel('signal');

% Area under the curve:  integral of x(t) dt   (trapz needs t to include dt)
A1     = trapz(t, y);
Afinal = trapz(t, Yfinal);
Arev   = trapz(t, RevYfinal);

% Energy of the signal:  integral of |x(t)|^2 dt
E1     = trapz(t, abs(y).^2);
Efinal = trapz(t, abs(Yfinal).^2);
Erev   = trapz(t, abs(RevYfinal).^2);

fprintf("Area  : original = %.4f, transformed = %.4f, transformed reversed = %.4f\n", A1, Afinal, Arev);
fprintf("Energy: original = %.4f, transformed = %.4f, transformed reversed = %.4f\n", E1, Efinal, Erev);

[p0, i0] = max(y);  [p1, i1] = max(Yfinal);  [p2, i2] = max(RevYfinal);
fprintf("Original signal peak:       %.4f at t = %.3f s\n", p0, t(i0));
fprintf("Final signal peak:          %.4f at t = %.3f s\n", p1, t(i1));
fprintf("Final reversed signal peak: %.4f at t = %.3f s\n", p2, t(i2));

energy = Efinal;
end
