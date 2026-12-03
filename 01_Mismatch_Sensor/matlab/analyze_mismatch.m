% Load NGSPICE Monte Carlo results
data = readtable('mc_results_16x.txt', 'Delimiter', ' ');
delta_v_mV = data.delta_v * 1000; % Convert Volts to millivolts

% Calculate Mean and Standard Deviation
mu = mean(delta_v_mV);
sigma = std(delta_v_mV);

% Calculate PUF Bit Balance (1 if delta_v > 0, else 0)
puf_bits = delta_v_mV > 0;
ones_percentage = mean(puf_bits) * 100;

fprintf('Mean Offset (mu): %.3f mV\n', mu);
fprintf('Mismatch Std Dev (sigma): %.3f mV\n', sigma);
fprintf('PUF Bit-1 Bias (Ideal = 50%%): %.2f%%\n', ones_percentage);

% Plot Histogram with Gaussian Fit
figure;
histfit(delta_v_mV, 25, 'normal');
grid on;
title(sprintf('SKY130 Mismatch Distribution (W=1.68, L=0.15u, Mult=4) | \\sigma = %.2f mV', sigma));
xlabel('\DeltaV = V_{out1} - V_{out2} (mV)');
ylabel('Number of Simulated Chips (out of 500)');