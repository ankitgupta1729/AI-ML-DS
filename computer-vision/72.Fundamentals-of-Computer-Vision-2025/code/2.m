clc;
clear;
close all;

% Image multiplication with a binary mask (course example6.m):
% multiplying element-wise by a 0/1 mask keeps the pixels where the mask is 1
% and blacks out everything else.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'cameraman.tif');

% cameraman.tif is a 256x256 uint8 grayscale image; im2double rescales to 0..1.
original_img1 = im2double(imread(imagePath));
[rows, cols, channels] = size(original_img1);

% Mask of the same size, all zeros: an all-black image.
mask = zeros(rows, cols);

figure('Name', 'Original image');
imshow(original_img1);

figure('Name', 'Empty mask');
imshow(mask);

% Set a rectangle to 1 (white): rows 50..150, columns 50..200.
mask(50:150, 50:200) = 1;
figure('Name', 'Rectangular mask');
imshow(mask);

% Element-wise multiplication (.*, not *): pixel * 1 keeps it, pixel * 0 = black.
mult_img = original_img1 .* mask;
fig = figure('Name', 'Image .* mask');
imshow(mult_img);

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
