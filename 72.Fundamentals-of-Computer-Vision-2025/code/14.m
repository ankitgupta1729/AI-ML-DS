clc;
clear;
close all;

% Median filter (course nonfilters.m + slide "Median filters").
%
% A median filter replaces every pixel by the MEDIAN of the pixels around it
% (default window 3 x 3): sort the 9 values and take the middle one (the 5th).
%   - Useful for salt & pepper noise: a noisy pixel is 0 (pepper) or 255
%     (salt), an extreme value. After sorting it ends up at one end of the
%     list, never in the middle, so it is simply thrown away.
%   - Preserves edges better than a mean (box) filter: the median is always
%     one of the real pixel values from the window, so it does not invent the
%     in-between greys that blur an edge.
% It is NON-LINEAR: sorting is not a weighted sum, so it cannot be written as
% a convolution with a kernel (unlike the box, Gaussian and Laplacian filters).
%
% imnoise(I, 'salt & pepper', d): d = fraction of pixels hit (0.05 = 5%),
% half of them set to 0 (black pepper), half to 255 (white salt).
% medfilt2(J) = 3 x 3 median; medfilt2(J, [m n]) = m x n window.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'eight.tif');

rand('state', 0);   % imnoise uses rand: same noise every run

% ---------------------------------------------------------------------------
% The course code.
I = imread(imagePath);                              % 242 x 308 uint8, four coins
I_noise = imnoise(I, 'salt & pepper', 0.05);
I_mfilt = medfilt2(I_noise);                        % 3 x 3 median

fprintf('I: %d x %d %s\n', size(I), class(I));
fprintf('noisy pixels: %.1f%% (asked for 5%%): pepper (0) %.1f%%, salt (255) %.1f%%\n', ...
    100 * mean(I_noise(:) ~= I(:)), 100 * mean(I_noise(:) == 0 & I(:) ~= 0), ...
    100 * mean(I_noise(:) == 255 & I(:) ~= 255));

% Figure 1: the three images from the course, side by side.
figure('Name', 'Course: original, noisy, median filtered');
subplot(1, 3, 1), imshow(I), title({'I = imread(''eight.tif'')', 'original'});
subplot(1, 3, 2), imshow(I_noise);
title({'imnoise(I, ''salt & pepper'', 0.05)', '5% of pixels -> black or white'});
subplot(1, 3, 3), imshow(I_mfilt);
title({'I\_mfilt = medfilt2(I\_noise)', '3 x 3 median: the dots are gone'});

% The course's imshowpair montages (imshowpair fills the whole figure,
% so each gets its own figure).
figure('Name', 'imshowpair(I, I_mfilt, "montage")');
imshowpair(I, I_mfilt, 'montage');
title('original (left)  vs  median filtered (right): a little softer, otherwise the same');
figure('Name', 'imshowpair(I_noise, I_mfilt, "montage")');
imshowpair(I_noise, I_mfilt, 'montage');
title('noisy (left)  vs  median filtered (right)');

% ---------------------------------------------------------------------------
% Figure 2: how the median works on one real 3 x 3 window: a background
% (bright, flat) pixel that became salt (255), with no other noise in its window.
isNoise = I_noise ~= I;
[r, c] = find(I_noise == 255 & isNoise & I > 150 & I < 240 & conv2(double(isNoise), ones(3), 'same') == 1);
k = find(r > 50 & r < 200 & c > 50 & c < 250, 1);
r = r(k); c = c(k);
win = double(I_noise(r - 1:r + 1, c - 1:c + 1));
sorted = sort(win(:))';
fprintf('\n3 x 3 window around pixel (%d, %d), centre = noise 255:\n', r, c);
disp(win);
fprintf('sorted : %s\n', mat2str(sorted));
fprintf('median = 5th value = %d   (the original pixel was %d)\n', sorted(5), I(r, c));
fprintf('mean   = %.1f          (the one 255 pulls the mean up)\n', mean(win(:)));

figure('Name', 'How the median filter works');
subplot(1, 3, 1);
imagesc(win, [0 255]); axis image; colormap(gray); set(gca, 'XTick', [], 'YTick', []);
for i = 1:3
    for j = 1:3
        text(j, i, num2str(win(i, j)), 'HorizontalAlignment', 'center', 'FontWeight', 'bold', ...
            'Color', [1 0 0]);
    end
end
title({sprintf('3 x 3 window at (%d, %d)', r, c), 'centre = salt noise (255)'});
subplot(1, 3, 2);
bar(sorted, 'FaceColor', [0.6 0.6 0.6]); hold on;
bar(5, sorted(5), 'FaceColor', 'b');
plot([0.5 9.5], mean(win(:)) * [1 1], 'r--', 'LineWidth', 2); hold off;
xlim([0.5 9.5]); ylim([200 265]); grid on;   % axis starts at 200 to show the gap
xlabel('position after sorting'); ylabel('value (axis starts at 200)');
legend('sorted values', 'median (5th)', 'mean', 'Location', 'southoutside');
title({'sort the 9 values', 'the noise ends up at the end, the median ignores it'});
subplot(1, 3, 3); axis off;
text(-0.1, 0.5, {sprintf('median = %d', sorted(5)), sprintf('mean   = %.1f', mean(win(:))), ...
              sprintf('true value = %d', I(r, c)), '', ...
              'median: the 255 is thrown away', 'mean: the 255 is spread over', ...
              '      all 9 pixels -> grey blob'}, 'FontSize', 10, 'FontName', 'Courier');

% ---------------------------------------------------------------------------
% Figure 3: median vs mean (box) vs Gaussian on the same noisy image.
% Error = mean |result - original| (0 = perfect).
I_box   = imfilter(I_noise, fspecial('average', 3), 'replicate');
I_gauss = imfilter(I_noise, fspecial('gaussian', 5, 1), 'replicate');
res   = {I_noise, I_mfilt, I_box, I_gauss};
names = {'noisy', 'median 3 x 3', 'mean (box) 3 x 3', 'Gaussian 5 x 5, sigma 1'};
rows = 20:100; cols = 60:150;                       % zoom on the top coin
fprintf('\nmean |result - original| (lower is better):\n');
figure('Name', 'Median vs mean vs Gaussian on salt & pepper noise');
for p = 1:4
    err = mean(abs(double(res{p}(:)) - double(I(:))));
    fprintf('  %-24s %.2f\n', names{p}, err);
    subplot(2, 4, p), imshow(res{p});
    hold on; rectangle('Position', [cols(1) rows(1) numel(cols) numel(rows)], 'EdgeColor', 'r'); hold off;
    title({names{p}, sprintf('error %.2f', err)});
    subplot(2, 4, p + 4), imshow(res{p}(rows, cols));
    title('zoom (red box)');
end
% mean/Gaussian: each dot is smeared into a grey blob instead of removed.

% ---------------------------------------------------------------------------
% Figure 4: edges and window size.
% (a) 1-D: a sharp step with two noise spikes. The median removes the spikes
% and keeps the step sharp; the mean spreads the spikes and ramps the step.
s = [50 * ones(1, 20), 200 * ones(1, 20)];
s([8 30]) = [255 0];                        % one salt, one pepper
s_pad = [s(1), s, s(end)];
s_med  = zeros(size(s)); s_mean = zeros(size(s));
for i = 1:numel(s)
    w3 = s_pad(i:i + 2);
    s_med(i)  = median(w3);
    s_mean(i) = mean(w3);
end

fig = figure('Name', 'Median keeps edges; window size');
subplot(2, 1, 1);
plot(s, 'k-o', 'MarkerSize', 4); hold on;
plot(s_mean, 'r-s', 'MarkerSize', 4, 'LineWidth', 1.5);
plot(s_med, 'b-', 'LineWidth', 2.5); hold off;
ylim([-10 420]); xlim([1 numel(s)]); grid on;
legend('signal: step + salt (x=8) + pepper (x=30)', 'mean of 3: spikes smeared, step ramped', ...
    'median of 3: spikes gone, step still sharp', 'Location', 'north');
title('1-D, window of 3');

% (b) bigger window = removes more noise but loses more detail.
sizes = [3 5 9];
for p = 1:3
    m = sizes(p);
    out = medfilt2(I_noise, [m m], 'symmetric');
    subplot(2, 3, 3 + p), imshow(out(rows, cols));
    title(sprintf('medfilt2(I\\_noise, [%d %d]): error %.2f', m, m, ...
        mean(abs(double(out(:)) - double(I(:))))));
end

% Border: medfilt2 pads with zeros by default, so pixels on the image edge
% see black padding and some turn dark (the dots along the course result's
% right and bottom edge). 'symmetric' padding avoids that.
I_msym = medfilt2(I_noise, [3 3], 'symmetric');
edgeMask = false(size(I)); edgeMask([1 end], :) = true; edgeMask(:, [1 end]) = true;
fprintf('\nborder pixels darker than 100: original %d, medfilt2 default (zero pad) %d, ''symmetric'' %d\n', ...
    nnz(I(edgeMask) < 100), nnz(I_mfilt(edgeMask) < 100), ...
    nnz(I_msym(edgeMask) < 100));

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
