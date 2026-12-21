clc; clear; close all;

data = load('data_to_curve_fit.txt');
x = data(:, 1);
y = data(:, 2);
N = length(x);

m1 = (x >= 1) & (x < 3);
m2 = (x >= 3) & (x < 6);
m3 = (x >= 6) & (x < 8);
m4 = (x >= 8) & (x <= 11);

p1 = polyfit(x(m1), y(m1), 1);
y1_hat = polyval(p1, x(m1));

p2 = polyfit(x(m2), y(m2), 2);
y2_hat = polyval(p2, x(m2));

p3 = polyfit(x(m3), y(m3), 1);
y3_hat = polyval(p3, x(m3));

exp_model = @(b, t) b(1) * exp(-b(2) * (t - 8)) + b(3);
obj_func = @(b) sum((y(m4) - exp_model(b, x(m4))).^2);
b_opt = fminsearch(obj_func, [70, 1.5, 20]);
y4_hat = exp_model(b_opt, x(m4));

y_hat = zeros(size(y));
y_hat(m1) = y1_hat;
y_hat(m2) = y2_hat;
y_hat(m3) = y3_hat;
y_hat(m4) = y4_hat;

residuals = y - y_hat;
norm2_res = norm(residuals, 2);
SE = sum(residuals.^2);
RMSE = sqrt(SE / N);
R2 = 1 - SE / sum((y - mean(y)).^2);

fprintf('=== Piecewise Fitting Equations ===\n');
fprintf('Seg 1 [1, 3) Linear:    y = %.4f*x + %.4f\n', p1(1), p1(2));
fprintf('Seg 2 [3, 6) Quadratic: y = %.4f*x^2 + %.4f*x + %.4f\n', p2(1), p2(2), p2(3));
fprintf('Seg 3 [6, 8) Linear:    y = %.4f*x + %.4f\n', p3(1), p3(2));
fprintf('Seg 4 [8, 11] Exp:      y = %.4f*exp(-%.4f*(x-8)) + %.4f\n', b_opt(1), b_opt(2), b_opt(3));

fprintf('\n=== Overall Key Performance Indicators (KPIs) ===\n');
fprintf('2-norm of residuals: %.4f\n', norm2_res);
fprintf('Squared Error (SE):  %.4f\n', SE);
fprintf('RMSE:                %.4f\n', RMSE);
fprintf('R^2:                 %.4f\n', R2);

figure('Color', 'w', 'Position', [100, 100, 900, 500]);
plot(x, y, '.', 'MarkerSize', 3, 'Color', [0.12 0.47 0.71]); hold on;
plot(x(m1), y1_hat, 'r-', 'LineWidth', 2.2);
plot(x(m2), y2_hat, 'g-', 'LineWidth', 2.2);
plot(x(m3), y3_hat, 'Color', [1 0.5 0], 'LineWidth', 2.2);
plot(x(m4), y4_hat, 'm-', 'LineWidth', 2.2);
grid on;
title(sprintf('Piecewise Curve Fitting (RMSE = %.4f, R^2 = %.4f)', RMSE, R2));
xlabel('x'); ylabel('y');
legend('Given Data (10,000 pts)', 'Seg 1 [1,3): Linear', ...
       'Seg 2 [3,6): Quadratic', 'Seg 3 [6,8): Linear', ...
       'Seg 4 [8,11]: Exp Decay', 'Location', 'northeast');
saveas(gcf, 'project2_curve_fit.png');
