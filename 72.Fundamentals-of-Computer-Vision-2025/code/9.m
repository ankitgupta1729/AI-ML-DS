clc;
clear;
close all;

% Gaussian filter (course: fspecial + imfilter).
%
% A box filter gives every neighbour the SAME weight. A Gaussian filter gives
% the centre pixel the biggest weight and smaller weights the further away a
% neighbour is, following the bell curve
%       G(x, y) = exp(-(x^2 + y^2) / (2 * sigma^2)),  then divided by its sum.
% sigma (the standard deviation) sets how wide the bell is: bigger sigma =
% more neighbours count = stronger blur. The kernel size (hsize) just has to be
% big enough to hold the bell: about 6*sigma + 1 (here 3 sigma on each side).
% Because near pixels count more than far ones, a Gaussian blur looks smooth
% and natural; a box blur of the same size looks blockier.
%
% fspecial('gaussian', hsize, sigma) builds the kernel (weights add up to 1).
% imfilter(I, h, ...) applies it (correlation; the Gaussian is symmetric so
% that is the same as convolution). Unlike conv2, imfilter returns the SAME
% class as the input, so a uint8 image stays uint8 and imshow works directly.
% imfilter's default padding is zeros -> dark edges; 'replicate' fixes that.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'cameraman.tif');

I = imread(imagePath); % 256 x 256 uint8

% ---------------------------------------------------------------------------
% The course commands.
h = fspecial('gaussian', [21 21], 3);              % 21 x 21 kernel, sigma = 3
filter_blur      = imfilter(I, h, 'same');          % zero padding (default)
filter_blur_repl = imfilter(I, h, 'replicate');     % repeat the edge pixels

c = 11; % centre of the 21 x 21 kernel
fprintf('Gaussian kernel 21 x 21, sigma = 3\n');
fprintf('  sum of all weights   = %.4f (so brightness is kept)\n', sum(h(:)));
fprintf('  centre weight        = %.4f\n', h(c, c));
fprintf('  3 pixels from centre = %.4f  (1 sigma away)\n', h(c, c + 3));
fprintf('  6 pixels from centre = %.4f  (2 sigma away)\n', h(c, c + 6));
fprintf('  corner weight        = %.2e (almost 0: 21 x 21 is big enough)\n', h(1, 1));
fprintf('  box filter 21 x 21 would give every pixel 1/441 = %.4f\n\n', 1 / 441);

fprintf('class: I = %s, imfilter result = %s (conv2 would give double)\n', ...
    class(I), class(filter_blur));

% Edge darkening from zero padding: mean of the outer 5-pixel frame.
frame = true(size(I)); frame(6:end - 5, 6:end - 5) = false;
fprintf('mean brightness of the outer 5-pixel frame: original %.1f, ''same'' (zero pad) %.1f, ''replicate'' %.1f\n', ...
    mean(double(I(frame))), mean(double(filter_blur(frame))), mean(double(filter_blur_repl(frame))));

% ---------------------------------------------------------------------------
% Figure 1: what the Gaussian kernel looks like, compared with a box kernel.
box = fspecial('average', [21 21]);
x = -10:10;
figure('Name', 'The Gaussian kernel');
subplot(1, 3, 1);
imagesc(h); axis image; colormap(gray); colorbar;
title({'h = fspecial(''gaussian'', [21 21], 3)', 'bright = big weight'});
subplot(1, 3, 2);
mesh(x, x, h); xlim([-10 10]); ylim([-10 10]);
title('the same kernel in 3-D: a bell');
xlabel('x'); ylabel('y'); zlabel('weight');
subplot(1, 3, 3);
plot(x, h(c, :), 'b-o', 'LineWidth', 1.5); hold on;
plot(x, box(c, :), 'r-s', 'LineWidth', 1.5); hold off;
xlim([-10 10]); ylim([0 0.026]); grid on; % headroom so the legend clears the peak
xlabel('distance from the centre pixel'); ylabel('weight');
legend('Gaussian: near pixels count more', 'box: every pixel counts the same', 'Location', 'north');
title('middle row of each kernel');

% ---------------------------------------------------------------------------
% Figure 2: the course result, plus the effect of the padding.
figure('Name', 'imfilter: zero padding vs replicate');
subplot(1, 3, 1), imshow(I), title('original');
subplot(1, 3, 2), imshow(filter_blur);
title({'imfilter(I, h, ''same'')', 'zero padding -> dark edges'});
subplot(1, 3, 3), imshow(filter_blur_repl);
title({'imfilter(I, h, ''replicate'')', 'edge pixels repeated -> clean edges'});

% The course's imshowpair montage (original | Gaussian blur).
figure('Name', 'imshowpair(I, filter_blur, "montage")');
imshowpair(I, filter_blur_repl, 'montage');
title('original (left)  vs  Gaussian blur, 21 x 21, sigma 3 (right)');

% ---------------------------------------------------------------------------
% Figure 4: sigma controls the blur; and Gaussian vs box at the same size.
sigmas = [1 3 6];
fig = figure('Name', 'sigma controls the blur; Gaussian vs box');
for p = 1:3
    s = sigmas(p);
    hs = fspecial('gaussian', 2 * ceil(3 * s) + 1, s); % size ~ 6*sigma + 1
    subplot(2, 3, p);
    imshow(imfilter(I, hs, 'replicate'));
    title(sprintf('Gaussian, sigma = %d (%d x %d)', s, size(hs)));
end
subplot(2, 3, 4), imshow(imfilter(I, h, 'replicate'));
title({'Gaussian 21 x 21, sigma 3', 'smooth, natural blur'});
subplot(2, 3, 5), imshow(imfilter(I, box, 'replicate'));
title({'box 21 x 21', 'much stronger, blockier blur'});
% A k x k box has a spread (std) of sqrt((k^2-1)/12): k = 11 gives 3.2, close to sigma 3.
subplot(2, 3, 6), imshow(imfilter(I, fspecial('average', [11 11]), 'replicate'));
title({'box 11 x 11: same spread as sigma 3', 'but blockier than the Gaussian'});

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
