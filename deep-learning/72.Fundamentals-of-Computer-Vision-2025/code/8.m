clc;
clear;
close all;

% Box filter (average / mean filter) and the effect of padding.
%
% A box filter replaces every pixel by the AVERAGE of the k x k pixels around
% it. Its kernel is all ones divided by the number of ones, e.g. for 3 x 3:
%   w = ones(3,3)/9  ->  every weight is 1/9, and the weights add up to 1.
% Adding up to 1 keeps the overall brightness the same. Averaging smooths out
% fine detail, so the image gets BLURRED; a bigger kernel blurs more.
% (The kernel is symmetric, so convolution and correlation are the same here.)
%
% At the border the kernel hangs off the image, so the missing pixels must be
% invented (padding):
%   'full'  pads with zeros and keeps every position -> output BIGGER  (N+k-1)
%   'same'  pads with zeros, keeps the centre         -> output SAME size (N)
%   'valid' no padding, only where the kernel fits     -> output SMALLER (N-k+1)
% Zero padding mixes black (0) into the averages near the border, which shows
% up as a dark frame: the "artifacts" from the slide. Replicate or mirror
% padding invents border pixels that look like the image, so no dark frame.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'cameraman.tif');

I = imread(imagePath); % 256 x 256 uint8 grayscale
[N, ~] = size(I);

% ---------------------------------------------------------------------------
% Figure 1: the bigger the box, the stronger the blur.
% 'same' keeps the size of I so the results can be compared directly.
% (conv2 on a uint8 image returns double values 0..255, so show with [].)
sizes = [3, 11, 21];
figure('Name', 'Box filter: bigger kernel = more blur');
subplot(1, 4, 1), imshow(I), title('original');
for p = 1:numel(sizes)
    k = sizes(p);
    w = ones(k, k);
    w = w / sum(w(:)); % each weight = 1/k^2, so the weights add up to 1
    subplot(1, 4, p + 1);
    imshow(conv2(I, w, 'same'), [0 255]);
    title({sprintf('%d x %d box filter', k, k), sprintf('each weight 1/%d = %.4f', k * k, 1 / (k * k))});
    fprintf('%2d x %2d kernel: every weight = 1/%d = %.4f, sum of weights = %g\n', ...
        k, k, k * k, w(1), sum(w(:)));
end

% ---------------------------------------------------------------------------
% The course: 21 x 21 box filter, conv2 with 'full', 'same' and 'valid'.
k = 21;
w = ones(k, k);
w = w / sum(w(:));
r = (k - 1) / 2; % kernel radius: 10 pixels on each side of the centre

J       = conv2(I, w, 'full');
J_same  = conv2(I, w, 'same');
J_valid = conv2(I, w, 'valid');

fprintf('\nimage %d x %d, kernel %d x %d\n', N, N, k, k);
fprintf('full : %d x %d  (N + k - 1 = %d)   bigger\n', size(J), N + k - 1);
fprintf('same : %d x %d  (N)                  same size\n', size(J_same));
fprintf('valid: %d x %d  (N - k + 1 = %d)   smaller\n', size(J_valid), N - k + 1);

% Why the course needs imshow(J, []): J is double with values 0..255, but
% imshow treats a double image as 0 (black) .. 1 (white), so almost every
% pixel is above 1 and shows as white. [] stretches min..max to black..white.
fprintf('\nJ is %s with values %.1f .. %.1f -> imshow(J) is almost all white, use imshow(J, [])\n', ...
    class(J), min(J(:)), max(J(:)));

% Figure 2: the three shapes drawn at their TRUE size and position.
% Each result is placed on the original image's pixel grid (XData/YData);
% the red square is where the original 256 x 256 image is.
% Figure 2 is 2 x 2: top-left shows why imshow needs [] for this result.
fig2 = figure('Name', 'conv2 shapes: full, same, valid (21 x 21 box)');
lim = [1 - r - 0.5, N + r + 0.5];  % same axes for all panels
shapes = {J, 1 - r, N + r, {'imshow(J) without []', 'double 0..255 -> almost all white'}; ...
          J, 1 - r, N + r, {sprintf('''full'' %d x %d: BIGGER', size(J)), 'dark frame from zero padding'}; ...
          J_same, 1, N, {sprintf('''same'' %d x %d: SAME size', size(J_same)), 'dark edges from zero padding'}; ...
          J_valid, 1 + r, N - r, {sprintf('''valid'' %d x %d: SMALLER', size(J_valid)), 'no padding, no dark edges'}};
for p = 1:4
    subplot(2, 2, p);
    if p == 1
        imshow(shapes{p, 1}, 'XData', [shapes{p, 2} shapes{p, 3}], 'YData', [shapes{p, 2} shapes{p, 3}]);
    else
        imshow(shapes{p, 1}, [0 255], 'XData', [shapes{p, 2} shapes{p, 3}], 'YData', [shapes{p, 2} shapes{p, 3}]);
    end
    hold on;
    rectangle('Position', [0.5 0.5 N N], 'EdgeColor', 'r', 'LineWidth', 1.5);
    hold off;
    axis on; xlim(lim); ylim(lim); set(gca, 'XTick', [], 'YTick', []);
    title(shapes{p, 4});
end

% ---------------------------------------------------------------------------
% Padding types from the slide: pad the image ourselves with padarray, then
% use 'valid' so conv2 adds no padding of its own. Padding r pixels on every
% side gives back a 256 x 256 result.
% (The course pads with padarray(I, [2 2], 'symmetric', 'post'), which pads
% only the bottom and right; padding both sides keeps the image centred.)
padTypes  = {0, 'replicate', 'symmetric'};
padNames  = {'zero', 'replicate', 'mirror (symmetric)'};
padResult = cell(1, 3);
for p = 1:3
    I_pad = padarray(I, [r r], padTypes{p}, 'both');
    padResult{p} = conv2(I_pad, w, 'valid');
end

% How dark is the border? Mean of the outer 5-pixel frame vs. the original.
frame = true(N); frame(6:end - 5, 6:end - 5) = false;
fprintf('\nmean brightness of the outer 5-pixel frame (original image: %.1f)\n', mean(double(I(frame))));
for p = 1:3
    fprintf('  %-19s padding: %.1f\n', padNames{p}, mean(padResult{p}(frame)));
end

% Figure 3: zero vs replicate vs mirror padding, plus one row's brightness.
fig = figure('Name', 'Padding types (21 x 21 box, all 256 x 256)');
for p = 1:3
    subplot(2, 3, p);
    imshow(padResult{p}, [0 255]);
    title(sprintf('%s padding', padNames{p}));
end
% The middle row (128) across the full width: zero padding drops towards 0
% near both edges; replicate and mirror stay close to the original.
row = 128;
subplot(2, 3, 4:6);
plot(1:N, double(I(row, :)), 'Color', [0.75 0.75 0.75]); hold on;
plot(1:N, padResult{1}(row, :), 'k', 'LineWidth', 1.5);
plot(1:N, padResult{2}(row, :), 'b', 'LineWidth', 1.5);
plot(1:N, padResult{3}(row, :), 'r--', 'LineWidth', 1.5);
hold off;
xlim([1 N]); ylim([0 255]);
xlabel('column'); ylabel('brightness');
legend('original row', 'zero padding (falls off at the edges)', 'replicate padding', 'mirror padding', ...
    'Location', 'south');
title(sprintf('Row %d after the 21 x 21 box filter', row));

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
