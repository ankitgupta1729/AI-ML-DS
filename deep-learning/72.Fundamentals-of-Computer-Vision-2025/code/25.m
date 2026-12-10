clc;
clear;
close all;

% Log transform of digital images (course logtrans_lec.m).
%
%   S = C * log(1 + I)
%
% log rises steeply near 0 and flattens out for large values, so:
%   dark pixels  -> spread apart, much brighter  (shadow detail appears)
%   bright pixels -> squeezed together            (highlights lose contrast)
% The "+1" keeps log away from log(0) = -Inf: a black pixel stays black.
% C scales the result so the brightest input maps to the top of the range:
%   C = top / log(1 + max(I))
%
% C depends on the data type (the course's on-screen note):
%   uint8 image (0..255): C = 255 / log(1 + 255) -> output 0..255
%   double image (0..1) : C = 1   / log(1 + 1)   -> output 0..1
% The course uses im2double (0..1) but C = 255/log(2), so S runs 0..255.
% imshow treats double as 0..1, so imshow(S) is almost all WHITE; imshow(S, [])
% or imshowpair (which rescales each image) hide the problem. With C = 1/log(2)
% S is already 0..1 and imshow(S) is correct.

pkg load image

% Resolve the image paths from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
dataFolder = fullfile(scriptFolder, '..', 'data');

% ---------------------------------------------------------------------------
% The course code (nyc.jpg).
I = rgb2gray(imread(fullfile(dataFolder, 'nyc.jpg')));   % MATLAB: im2gray(imread(...))
I = im2double(I);
C = 255 / log(1 + 1);
S = C * log(1 + I);

C1 = 1 / log(1 + 1);            % the corrected constant for a double image
S1 = C1 * log(1 + I);

fprintf('I: %s, %.2f .. %.2f\n', class(I), min(I(:)), max(I(:)));
fprintf('course  C = 255/log(2) = %.1f -> S  = %.1f .. %.1f  (%.0f%% of pixels > 1 = white in imshow)\n', ...
    C, min(S(:)), max(S(:)), 100 * mean(S(:) > 1));
fprintf('correct C = 1/log(2)   = %.3f -> S1 = %.2f .. %.2f\n', C1, min(S1(:)), max(S1(:)));
fprintf('S / S1 = 255 everywhere: %d (same picture, only the scale differs)\n', ...
    max(abs(S(:) - 255 * S1(:))) < 1e-9);
fprintf('mean brightness: I %.3f -> S1 %.3f  (the log brightens the image)\n\n', mean(I(:)), mean(S1(:)));

% Figure 1: the course result, and why the constant matters.
figure('Name', 'Log transform: the course result');
subplot(2, 2, 1), imshow(I), title('I (nyc.jpg, double 0..1)');
subplot(2, 2, 2), imshow(S);
title({'imshow(S), C = 255/log(2)', 'S is 0..255 -> almost all white'});
subplot(2, 2, 3), imshow(S, []), title({'imshow(S, [])', 'rescaled: looks right'});
subplot(2, 2, 4), imshow(S1), title({'imshow(S1), C = 1/log(2)', 'already 0..1: correct'});

figure('Name', 'imshowpair(I, S, "montage")');
imshowpair(I, S1, 'montage');
title('original (left)  vs  log transform (right): shadows brighter, sky barely changes');

% ---------------------------------------------------------------------------
% Figure 3: the transfer curve - what happens to each grey level.
r = linspace(0, 1, 256);
s = C1 * log(1 + r);
figure('Name', 'Log transform curve');
plot(r, s, 'b', 'LineWidth', 2); hold on;
plot(r, r, 'k--');
for v = [0.1 0.5 0.9]
    sv = C1 * log(1 + v);
    plot([v v], [0 sv], 'r:', [0 v], [sv sv], 'r:');
    text(v + 0.01, sv - 0.04, sprintf('%.1f -> %.2f', v, sv), 'Color', 'r');
end
hold off; axis square; grid on; xlim([0 1]); ylim([0 1]);
xlabel('input I'); ylabel('output S = log(1+I) / log(2)');
legend('log transform', 'no change (S = I)', 'Location', 'southeast');
title({'steep at the dark end: 0..0.1 spreads to 0..0.14,', 'flat at the bright end: 0.9..1 squeezes into 0.93..1'});

fprintf('slope of the curve: %.2f at I = 0 (dark stretched), %.2f at I = 1 (bright squeezed)\n', ...
    C1 / (1 + 0), C1 / (1 + 1));

% ---------------------------------------------------------------------------
% Figure 4: the three images from the video, with histograms.
names = {'nyc.jpg', 'cameraman.tif', 'car.jpg'};
fig = figure('Name', 'Log transform on the three course images');
for k = 1:3
    A = imread(fullfile(dataFolder, names{k}));
    if size(A, 3) == 3, A = rgb2gray(A); end
    A = im2double(A);
    B = C1 * log(1 + A);
    subplot(3, 3, 3 * k - 2), imshow(A), title(names{k});
    subplot(3, 3, 3 * k - 1), imshow(B), title('log transform');
    subplot(3, 3, 3 * k);
    [ca, x] = imhist(A); cb = imhist(B);
    plot(x, ca, 'k', x, cb, 'b'); xlim([0 1]); grid on;
    if k == 1, legend('original', 'log', 'Location', 'northwest'); end
    title('histogram: moves to the right');
    fprintf('%-14s mean %.3f -> %.3f\n', names{k}, mean(A(:)), mean(B(:)));
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
