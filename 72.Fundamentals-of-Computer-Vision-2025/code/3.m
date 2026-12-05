clc;
clear;
close all;

% Image averaging (course example5.m):
% 1 - read the base image f(x,y)
% 2 - get its size
% 3 - add random noise N times and average the noisy images:
%     sumImage = sum of all noisy images, AverageImage = sumImage / N.
%     The noise averages out, so the result is much smoother than one noisy image.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'car.jpg');

N = 10;

% Read the base (original) image f(x,y), rescaled to double 0..1.
original_img1 = im2double(imread(imagePath));

% Get the size. car.jpg is RGB, so channels = 3.
[rows, cols, channels] = size(original_img1);
imagesize = [rows, cols];

% Initialize the sum image. rows x cols plus a rows x cols x 3 image broadcasts
% to rows x cols x 3 (implicit expansion in both MATLAB and Octave).
sumImage = zeros(imagesize);

for k = 1:N
    % rand gives uniform noise in 0..1, so 0.5*rand adds 0..0.5 (mean 0.25).
    % The same rows x cols noise is added to all 3 channels, as in the course.
    noisyimage = original_img1 + 0.5 * rand(imagesize);

    sumImage = sumImage + noisyimage;
end

% Average: the random part shrinks, leaving original + 0.25 (mean of the noise),
% which is why the averaged image looks brighter than the original.
AverageImage = sumImage / N;

% For RGB images MATLAB's imshow ignores [] and clips values above 1;
% min(..., 1) does that clipping explicitly so Octave shows the same result.
fig = figure('Name', 'Image averaging');
subplot(1, 3, 1), imshow(original_img1),         title('original Image');
subplot(1, 3, 2), imshow(min(noisyimage, 1)),   title('Noisy Image');
subplot(1, 3, 3), imshow(min(AverageImage, 1)), title('Average Image');

% Keep the Octave task alive until the figure is closed.
waitfor(fig);
