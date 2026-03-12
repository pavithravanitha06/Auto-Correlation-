// Clear workspace and console
clc;
clear;
// Input signal
x = [1 2 3 4 3 2 1];
N = length(x);

// Initialize autocorrelation vector
r = zeros(1, 2*N - 1);

// Lag values
lags = -(N-1):(N-1);

// Autocorrelation computation
for k = 1:(2*N - 1)
    lag = lags(k);
    sum_val = 0;
    
    for n = 1:N
        if (n - lag >= 1) & (n - lag <= N) then
            sum_val = sum_val + x(n) * x(n - lag);
        end
    end
    
    r(k) = sum_val;
end

// Display results
disp("Input Signal x(n):");
disp(x);

disp("Autocorrelation r(k):");
disp(r);

// Plot input signal
figure(1);
subplot(2,1,1);
plot2d3(0:N-1, x);
xlabel("n");
ylabel("x(n)");
title("Input Signal");

// Plot autocorrelation
subplot(2,1,2);
plot2d3(lags, r);
xlabel("Lag (k)");
ylabel("r(k)");
title("Autocorrelation of Signal");
