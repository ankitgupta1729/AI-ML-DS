clc;
clear;
close all;

% Gamma correction / power-law transform (course gamma_correc.m).
%
%   S = C * I .^ gamma        (I as double, 0..1; C = 1 keeps S in 0..1)
%
%   gamma < 1  (0.5, 0.1): the curve bows UP   -> image gets BRIGHTER,
%                          dark tones are stretched (like the log transform)
%   gamma = 1            : no change
%   gamma > 1  (3)       : the curve bows DOWN -> image gets DARKER,
%                          bright tones are stretched, shadows crushed
% 0 and 1 never move (0^g = 0, 1^g = 1), so black and white stay put.
% .^ (with the dot) raises EACH pixel to the power; ^ alone would be a matrix
% power and fail on a non-square image.
% For a colour image the same power is applied to R, G and B separately.
%
% Note: "gamma" is also the name of a built-in function (the gamma function);
% using it as a variable hides that function. The script calls it g.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imgPath = fullfile(scriptFolder, '..', 'data', 'nyc.jpg');

% ---------------------------------------------------------------------------
% The course code: grey first, then the colour image.
Igray = im2double(rgb2gray(imread(imgPath)));   % MATLAB: im2gray(imread(...))
Icol  = im2double(imread(imgPath));
C = 1;
gs = [0.5 0.1 3];

fprintf('mean brightness of the grey image: %.3f\n', mean(Igray(:)));
for g = gs
    S = C * (Igray .^ g);
    if g < 1, txt = 'brighter'; else, txt = 'darker'; end
    fprintf('  gamma = %-3g -> mean %.3f, range %.2f..%.2f  (%s)\n', g, mean(S(:)), ...
        min(S(:)), max(S(:)), txt);
end

% Figure 1: the course's imshowpair (grey, gamma 0.5).
figure('Name', 'imshowpair(I, S, "montage"), grey, gamma 0.5');
imshowpair(Igray, C * (Igray .^ 0.5), 'montage');
title('grey: original (left)  vs  gamma = 0.5 (right): brighter, shadow detail visible');

% Figure 2: colour image with the three gammas from the video.
figure('Name', 'Gamma on the colour image');
subplot(2, 2, 1), imshow(Icol), title('original (gamma = 1)');
for k = 1:3
    subplot(2, 2, k + 1), imshow(C * (Icol .^ gs(k)));
    if gs(k) < 1
        txt = 'brighter';
    else
        txt = 'darker';
    end
    title(sprintf('gamma = %g: %s', gs(k), txt));
end

% Figure 3: the transfer curves.
r = linspace(0, 1, 256);
allg = [0.1 0.25 0.5 1 2 3];
fig = figure('Name', 'Gamma curves');
subplot(1, 2, 1); hold on;
cols = lines(numel(allg));
for k = 1:numel(allg)
    plot(r, r .^ allg(k), 'Color', cols(k, :), 'LineWidth', 2);
end
hold off; axis square; grid on;
xlabel('input I'); ylabel('output S = I^{gamma}');
legend(arrayfun(@(x) sprintf('gamma = %g', x), allg, 'UniformOutput', false), 'Location', 'southeast');
title({'gamma < 1 bows up (brighter)', 'gamma > 1 bows down (darker)'});

% Where does mid-grey 0.5 go? 0.5^0.5 = 0.71, 0.5^0.1 = 0.93, 0.5^3 = 0.125.
subplot(1, 2, 2);
[c0, x] = imhist(Igray);
plot(x, c0, 'k', 'LineWidth', 1.5); hold on;
for k = 1:3
    plot(x, imhist(C * (Igray .^ gs(k))), 'LineWidth', 1.2);
end
hold off; grid on; xlim([0 1]); ylim([0 3 * max(c0)]);   % gamma 3 spike at 0 goes off the top
legend('original', 'gamma 0.5', 'gamma 0.1', 'gamma 3', 'Location', 'north');
title({'histograms: gamma < 1 pushes right,', 'gamma = 3 piles everything near black'});
xlabel('grey level');

fprintf('\nmid-grey 0.5 becomes: gamma 0.5 -> %.2f, gamma 0.1 -> %.2f, gamma 3 -> %.3f\n', ...
    0.5^0.5, 0.5^0.1, 0.5^3);
fprintf('gamma 0.1 is so strong that %.0f%% of pixels end up above 0.8 (washed out)\n', ...
    100 * mean(Igray(:) .^ 0.1 > 0.8));

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
