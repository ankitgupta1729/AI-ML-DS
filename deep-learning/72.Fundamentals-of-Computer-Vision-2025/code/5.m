clc;
clear;
close all;

% Histogram and histogram equalization (course histeq_.m).
%
% A histogram counts how many pixels have each intensity (0 = black ... 1 = white).
% A dark image has most of its pixels piled up on the left (low intensities).
% Histogram equalization remaps the intensities so they spread over the whole
% 0..1 range, which brightens dark areas and increases the contrast.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'nyc.jpg');

img = imread(imagePath); % uint8 RGB, values 0..255

% ---------------------------------------------------------------------------
% Histogram of the original image.
% (EdgeColor 'none' removes the black bar outlines so the bar colour shows.)
% img(:) puts every value of all 3 channels into one column; im2double scales
% them to 0..1; hist with 256 bins returns the counts (hx) and bin centres (hy).
[hx, hy] = hist(im2double(img(:)), 256);

% Normalized histogram: divide the counts by the number of values, so each bar
% is the fraction of values in that bin and all bars add up to 1.
% (The course divides by h*w; img(:) holds h*w*c values for an RGB image, so
% dividing by h*w*c is what makes the bars sum to 1. The shape is the same.)
[h, w, c] = size(img);
nhx = hx ./ (h * w * c);

figure('Name', 'Original image and its histogram');
subplot(1, 3, 1), imshow(img), title('Original image');
subplot(1, 3, 2), set(bar(hy, hx, 'green'), 'EdgeColor', 'none'), title('Histogram (counts)');
xlabel('intensity'), ylabel('number of values'), xlim([0 1]);
subplot(1, 3, 3), set(bar(hy, nhx, 'blue'), 'EdgeColor', 'none'), title('Normalized histogram');
xlabel('intensity'), ylabel('fraction of values'), xlim([0 1]);

% ---------------------------------------------------------------------------
% Histogram equalization.
% MATLAB's histeq(img) treats the RGB array as one set of intensity values.
% Octave's histeq only accepts 2-D images, so equalize all the values as one
% column and reshape back to the image size; this gives the same result.
% MATLAB returns uint8 for a uint8 input, Octave returns double: im2uint8 matches MATLAB.
Ieq = im2uint8(reshape(histeq(img(:)), size(img)));

% Histogram of the equalized image (Ieq is uint8 like img).
[hxe, hye] = hist(im2double(Ieq(:)), 256);

% Normalized histogram for Ieq (hist equalized image).
[h, w, c] = size(Ieq);
nhxe = hxe ./ (h * w * c);

figure('Name', 'Equalized image and its histogram');
subplot(1, 3, 1), imshow(Ieq), title('Equalized image');
subplot(1, 3, 2), set(bar(hye, hxe, 'green'), 'EdgeColor', 'none'), title('Histogram (counts)');
xlabel('intensity'), ylabel('number of values'), xlim([0 1]);
subplot(1, 3, 3), set(bar(hye, nhxe, 'blue'), 'EdgeColor', 'none'), title('Normalized histogram');
xlabel('intensity'), ylabel('fraction of values'), xlim([0 1]);

% ---------------------------------------------------------------------------
% Before and after, side by side.
fig = figure('Name', 'Original (left) vs histogram equalized (right)');
imshowpair(img, Ieq, 'montage');
title('Original (left)  vs  histogram equalized (right)');

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
