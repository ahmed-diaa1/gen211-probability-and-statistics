data = [78, 85, 92, 64, 105, 88, 72, 98, 81, 110, 69, 75, 83, 90, 94, 101, 86, 79, 88, 95, 71, 67, 108, 84, 91, 77, 82, 89, 93, 100, 76, 80, 87, 96, 73, 104, 68, 82, 88, 92, 85, 74, 97, 81, 89];

fprintf('Original Data:\n');
fprintf('%d ', data);
fprintf('\n');

n = numel(data);
min_val = min(data);
max_val = max(data);

fprintf('\nBasic Statistical Analysis\n');
fprintf('Number of Observations: %d\n', n);
fprintf('Minimum Value: %d\n', min_val);
fprintf('Maximum Value: %d\n', max_val);

class_low = [64, 72, 80, 88, 96, 104];
class_high = [71, 79, 87, 95, 103, 111];
midpoints = (class_low + class_high) / 2;

frequencies = zeros(1, numel(class_low));
for k = 1:numel(class_low)
    frequencies(k) = sum(data >= class_low(k) & data <= class_high(k));
end

bound_low = class_low - 0.5;
bound_high = class_high + 0.5;
relative_frequencies = frequencies / n;
cumulative_frequencies = cumsum(frequencies);
cumulative_relative_frequencies = cumulative_frequencies / n;

labels = cell(1, numel(class_low));
bound_labels = cell(1, numel(class_low));
for k = 1:numel(class_low)
    labels{k} = sprintf('%d-%d', class_low(k), class_high(k));
    bound_labels{k} = sprintf('%g-%g', bound_low(k), bound_high(k));
end

fprintf('\nFrequency Distribution Table:\n');
fprintf('%-13s%-19s%-10s%-11s%-15s%-10s%s\n', 'Class Limits', 'Class Boundaries', 'Midpoint', 'Frequency', 'Relative Freq', 'Cum. Freq', 'Cum. Rel. Freq');
for k = 1:numel(class_low)
    fprintf('%-13s%-19s%-10.1f%-11d%-15.4f%-10d%.4f\n', labels{k}, bound_labels{k}, midpoints(k), frequencies(k), relative_frequencies(k), cumulative_frequencies(k), cumulative_relative_frequencies(k));
end

raw_mean = sum(data) / n;
raw_pop_var = sum((data - raw_mean).^2) / n;
raw_samp_var = sum((data - raw_mean).^2) / (n - 1);

fprintf('\nRaw Data Mean: %.4f\n', raw_mean);
fprintf('Raw Data Population Variance: %.4f\n', raw_pop_var);
fprintf('Raw Data Sample Variance: %.4f\n', raw_samp_var);

grouped_mean = sum(frequencies .* midpoints) / n;
grouped_pop_var = sum(frequencies .* (midpoints - grouped_mean).^2) / n;
grouped_samp_var = sum(frequencies .* (midpoints - grouped_mean).^2) / (n - 1);

fprintf('\nGrouped Data Mean: %.4f\n', grouped_mean);
fprintf('Grouped Data Population Variance: %.4f\n', grouped_pop_var);
fprintf('Grouped Data Sample Variance: %.4f\n', grouped_samp_var);

x = 1:numel(class_low);
ogive_x = [63.5, bound_high];
ogive_y = [0, cumulative_frequencies];
ogive_y_rel = [0, cumulative_relative_frequencies];

fig = figure('visible', 'off', 'Units', 'inches', 'Position', [0 0 8 5]);
set(fig, 'PaperUnits', 'inches', 'PaperPosition', [0 0 8 5], 'PaperSize', [8 5]);
bar(x, frequencies, 1.0, 'FaceColor', [0.298 0.447 0.690], 'EdgeColor', 'k');
set(gca, 'xtick', x, 'xticklabel', labels, 'FontSize', 11);
set(gca, 'ygrid', 'on', 'xgrid', 'off', 'gridcolor', [0.8 0.8 0.8], 'gridalpha', 0.6);
xlim([0.2 6.8]);
ylim([0 12.6]);
set(gca, 'ytick', 0:2:12);
title('Histogram for Class Frequencies', 'FontSize', 12);
xlabel('Class Limits');
ylabel('Frequency');
print(fig, 'p1_histogram_freq.png', '-dpng', '-r150');
close(fig);

fig = figure('visible', 'off', 'Units', 'inches', 'Position', [0 0 8 5]);
set(fig, 'PaperUnits', 'inches', 'PaperPosition', [0 0 8 5], 'PaperSize', [8 5]);
plot(midpoints, frequencies, '-o', 'LineWidth', 2, 'Color', [0.867 0.518 0.322], 'MarkerFaceColor', [0.867 0.518 0.322], 'MarkerSize', 6);
set(gca, 'FontSize', 11);
grid on;
set(gca, 'gridcolor', [0.8 0.8 0.8], 'gridalpha', 0.6);
xlim([65.5 109.5]);
ylim([3.6 12.4]);
set(gca, 'xtick', 65:5:105, 'ytick', 4:12);
title('Frequency Polygon', 'FontSize', 12);
xlabel('Class Midpoints');
ylabel('Frequency');
print(fig, 'p1_polygon_freq.png', '-dpng', '-r150');
close(fig);

fig = figure('visible', 'off', 'Units', 'inches', 'Position', [0 0 8 5]);
set(fig, 'PaperUnits', 'inches', 'PaperPosition', [0 0 8 5], 'PaperSize', [8 5]);
plot(ogive_x, ogive_y, '-o', 'LineWidth', 2, 'Color', [0.333 0.659 0.408], 'MarkerFaceColor', [0.333 0.659 0.408], 'MarkerSize', 6);
set(gca, 'FontSize', 11);
grid on;
set(gca, 'gridcolor', [0.8 0.8 0.8], 'gridalpha', 0.6);
xlim([61.1 113.9]);
ylim([-2.25 47.25]);
set(gca, 'xtick', 60:10:110, 'ytick', 0:10:40);
title('Ogive Curve (Cumulative Frequency)', 'FontSize', 12);
xlabel('Class Boundaries');
ylabel('Cumulative Frequency');
print(fig, 'p1_ogive_freq.png', '-dpng', '-r150');
close(fig);

fig = figure('visible', 'off', 'Units', 'inches', 'Position', [0 0 8 5]);
set(fig, 'PaperUnits', 'inches', 'PaperPosition', [0 0 8 5], 'PaperSize', [8 5]);
bar(x, relative_frequencies, 1.0, 'FaceColor', [0.506 0.447 0.702], 'EdgeColor', 'k');
set(gca, 'xtick', x, 'xticklabel', labels, 'FontSize', 11);
set(gca, 'ygrid', 'on', 'xgrid', 'off', 'gridcolor', [0.8 0.8 0.8], 'gridalpha', 0.6);
xlim([0.2 6.8]);
ylim([0 0.28]);
set(gca, 'ytick', 0:0.05:0.25);
title('Histogram for Class Relative Frequencies', 'FontSize', 12);
xlabel('Class Limits');
ylabel('Relative Frequency');
print(fig, 'p1_histogram_rel.png', '-dpng', '-r150');
close(fig);

fig = figure('visible', 'off', 'Units', 'inches', 'Position', [0 0 8 5]);
set(fig, 'PaperUnits', 'inches', 'PaperPosition', [0 0 8 5], 'PaperSize', [8 5]);
plot(midpoints, relative_frequencies, '-o', 'LineWidth', 2, 'Color', [0.769 0.306 0.322], 'MarkerFaceColor', [0.769 0.306 0.322], 'MarkerSize', 6);
set(gca, 'FontSize', 11);
grid on;
set(gca, 'gridcolor', [0.8 0.8 0.8], 'gridalpha', 0.6);
xlim([65.5 109.5]);
ylim([0.08 0.276]);
set(gca, 'xtick', 65:5:105, 'ytick', 0.1:0.025:0.25);
title('Frequency Polygon for Relative Frequencies', 'FontSize', 12);
xlabel('Class Midpoints');
ylabel('Relative Frequency');
print(fig, 'p1_polygon_rel.png', '-dpng', '-r150');
close(fig);

fig = figure('visible', 'off', 'Units', 'inches', 'Position', [0 0 8 5]);
set(fig, 'PaperUnits', 'inches', 'PaperPosition', [0 0 8 5], 'PaperSize', [8 5]);
plot(ogive_x, ogive_y_rel, '-o', 'LineWidth', 2, 'Color', [0.576 0.471 0.376], 'MarkerFaceColor', [0.576 0.471 0.376], 'MarkerSize', 6);
set(gca, 'FontSize', 11);
grid on;
set(gca, 'gridcolor', [0.8 0.8 0.8], 'gridalpha', 0.6);
xlim([61.1 113.9]);
ylim([-0.05 1.05]);
set(gca, 'xtick', 60:10:110, 'ytick', 0:0.2:1);
title('Ogive Curve for Cumulative Relative Frequencies', 'FontSize', 12);
xlabel('Class Boundaries');
ylabel('Cumulative Relative Frequency');
print(fig, 'p1_ogive_rel.png', '-dpng', '-r150');
close(fig);
