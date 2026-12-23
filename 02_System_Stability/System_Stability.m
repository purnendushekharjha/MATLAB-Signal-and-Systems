function Stability = System_Stability(Dsignal, Csignal, a, c)
    n = length(a);
    l = 0:length(Dsignal)-1;
    DStability = strings(1,n);
    % DISCRETE-TIME SYSTEM
    figure;
    for i = 1:n
        num = 1;
        den = [1 a(i)];
        DStability(i) = "STABLE";
        Y = filter(num, den, Dsignal);
        p = roots(den);
        for j = 1:length(p)
            if abs(p(j)) >= 1
                DStability(i) = "UNSTABLE";
                break;
            end
        end
        subplot(2,2,i);
        stem(l,Y,'filled');
        title("Response for a = " + string(a(i)));
        xlabel('Time[n]')
        ylabel('Magnitude')
        legend(DStability(i));
    end
    % CONTINUOUS-TIME SYSTEM
    t = 0:1e-3:(length(Csignal)-1)*1e-3;
    CStability = strings(1,length(c));
    figure;
    for i = 1:length(c)
        sys = tf(4,[1 c(i) 4]);
        pc = pole(sys);
        CStability(i) = "STABLE";
        for j = 1:length(pc)
            if real(pc(j)) >= 0
                CStability(i) = "UNSTABLE";
                break;
            end
        end
        h = lsim(sys,Csignal,t);
        subplot(2,2,i);
        plot(t,h, 'LineWidth',1.5);
        title("Response for c = " + string(c(i)));
        xlabel('Time')
        ylabel('Magnitude')
        legend(CStability(i));
    end
    % DISPLAY RESULTS
    disp("Discrete-time stability:");
    disp(DStability);
    disp("Continuous-time stability:");
    disp(CStability);
    Stability = [DStability; CStability];
end
