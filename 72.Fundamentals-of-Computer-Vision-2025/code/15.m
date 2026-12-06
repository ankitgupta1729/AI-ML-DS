clc;
clear;
close all;

% Standard deviation filter (course nonfilters.m, slide "Standard deviation Filter").
%
% stdfilt replaces every pixel by the STANDARD DEVIATION of the pixels in its
% neighbourhood (default 3 x 3):
%   std = how far the values spread around their mean.
%   flat area (all pixels about equal)  -> std about 0   -> dark
%   edge / texture (big differences)    -> std large     -> bright
% So the output is a map of "how busy" each part of the image is: a texture /
% edge detector. Like the median it is NON-LINEAR (a square root of squared
% differences, not a weighted sum), so it is not a convolution.
%
% stdfilt(I)         3 x 3 neighbourhood
% stdfilt(I, nhood)  any neighbourhood: nhood = true(5) is 5 x 5, true(21) is 21 x 21
% The result is DOUBLE in the image's grey units (0..~128 for uint8), so show it
% with imshow(J, []). Borders use symmetric (mirror) padding.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'dog.jpg');

rand('state', 0);   % imnoise uses rand: same noise every run

% ---------------------------------------------------------------------------
% The slide example: a 5 x 5 image, the 3 x 3 window around the pixel 6.
A = [ 17  24 250   8  15;
      23   5 237  14  16;
       4   6 244  20  22;
      10  12 253 251   3;
      11  18 240 239   9];
w = A(2:4, 1:3);                       % window centred on A(3,2) = 6
S = stdfilt(A);                        % stdfilt on the whole 5 x 5
fprintf('slide window (centre A(3,2) = 6):\n'); disp(w);
fprintf('std([23 5 237 4 6 244 10 12 253]) = %.2f   (divides by N-1 = 8)\n', std(w(:)));
fprintf('same with std(x, 1)               = %.2f   (divides by N = 9)\n', std(w(:), 1));
fprintf('stdfilt(A) at (3,2)               = %.2f   -> the slide''s 113.5 is a typo\n\n', S(3, 2));

figure('Name', 'Slide example: stdfilt on a 5 x 5 image');
subplot(1, 2, 1);
imagesc(A, [0 255]); axis image; colormap(gray); set(gca, 'XTick', [], 'YTick', []);
for i = 1:5
    for j = 1:5
        text(j, i, num2str(A(i, j)), 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', 'r');
    end
end
hold on; rectangle('Position', [0.5 1.5 3 3], 'EdgeColor', 'b', 'LineWidth', 3); hold off;
title({'input A (blue = 3 x 3 window around 6)', 'dark and bright pixels mixed -> big spread'});
subplot(1, 2, 2);
imagesc(S, [0 140]); axis image; colormap(gray); set(gca, 'XTick', [], 'YTick', []);
for i = 1:5
    for j = 1:5
        text(j, i, sprintf('%.1f', S(i, j)), 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', 'r');
    end
end
hold on; rectangle('Position', [1.5 2.5 1 1], 'EdgeColor', 'b', 'LineWidth', 3); hold off;
title({'stdfilt(A): every pixel = std of its 3 x 3 window', ...
       sprintf('blue = %.2f (border pixels use mirror padding)', S(3, 2))});

% ---------------------------------------------------------------------------
% The course code on the dog image.
I = imread(imagePath);                              % 750 x 500 RGB
I_gray = rgb2gray(I);                               % MATLAB: im2gray(I)

% Median filter on salt & pepper noise (8% this time).
I_noise = imnoise(I_gray, 'salt & pepper', 0.08);
I_mfilt = medfilt2(I_noise);

figure('Name', 'figure(1): median filter, 8% salt & pepper');
imshowpair(I_noise, I_mfilt, 'montage');
title('imshowpair(I\_noise, I\_mfilt, ''montage''): noisy (left) vs median 3 x 3 (right)');

% Standard deviation filter: default 3 x 3, then 5 x 5 and 21 x 21.
I_std3  = stdfilt(I_gray);
I_std5  = stdfilt(I_gray, true(5));
I_std21 = stdfilt(I_gray, true(21));
fprintf('I_gray %d x %d %s -> stdfilt gives %s\n', size(I_gray), class(I_gray), class(I_std3));
fprintf('  3 x 3 : min %.1f, max %.1f, median %.1f\n', min(I_std3(:)),  max(I_std3(:)),  median(I_std3(:)));
fprintf('  5 x 5 : min %.1f, max %.1f, median %.1f\n', min(I_std5(:)),  max(I_std5(:)),  median(I_std5(:)));
fprintf('  21x21 : min %.1f, max %.1f, median %.1f\n', min(I_std21(:)), max(I_std21(:)), median(I_std21(:)));
fprintf('  imshow(J) without [] treats double as 0..1: %.0f%% of pixels would be pure white\n', ...
    100 * mean(I_std3(:) >= 1));

% Figure: the course's figure(2) and figure(3), with each result rescaled.
figure('Name', 'stdfilt: neighbourhood size');
subplot(1, 4, 1), imshow(I_gray), title({'I\_gray', 'original'});
subplot(1, 4, 2), imshow(I_std3, []);
title({'stdfilt(I\_gray)', '3 x 3: thin edges + fine texture'});
subplot(1, 4, 3), imshow(I_std5, []);
title({'stdfilt(I\_gray, true(5))', '5 x 5: thicker edges'});
subplot(1, 4, 4), imshow(I_std21, []);
title({'stdfilt(I\_gray, true(21))', '21 x 21: broad "busy" regions'});

% ---------------------------------------------------------------------------
% What the numbers mean: std in a flat snow patch vs on the dog's face.
snow = I_std5(650:700, 50:150);                     % smooth snow, bottom-left
face = I_std5(455:510, 225:295);                    % eyes and nose
fprintf('\n5 x 5 std: flat snow patch mean %.1f,  dog''s face (eyes, nose) mean %.1f\n', ...
    mean(snow(:)), mean(face(:)));

% Use: threshold the 21 x 21 std map to separate "busy" from "flat" areas.
% (graythresh = Otsu's method, works on values 0..1, so rescale first.)
J = mat2gray(I_std21);
level = graythresh(J);
busy = J > level;
fprintf('Otsu threshold on the 21 x 21 std map: %.3f -> %.0f%% of the image is "busy"\n', ...
    level, 100 * mean(busy(:)));

fig = figure('Name', 'Reading the std map');
subplot(1, 3, 1), imshow(I_gray);
hold on;
rectangle('Position', [50 650 100 50], 'EdgeColor', 'b', 'LineWidth', 2);
rectangle('Position', [225 455 70 55], 'EdgeColor', 'r', 'LineWidth', 2);
hold off;
title({'blue = flat snow, red = face', sprintf('5 x 5 std: %.1f vs %.1f', mean(snow(:)), mean(face(:)))});
subplot(1, 3, 2), imshow(I_std5, []); colorbar;
title({'stdfilt 5 x 5 (colour bar = std', 'in grey levels): dark flat, bright busy'});
subplot(1, 3, 3), imshow(busy);
title({'21 x 21 std map > Otsu threshold', 'white = textured (trees, dog''s face), black = smooth snow + fur'});

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
