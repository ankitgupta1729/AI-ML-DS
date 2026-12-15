clc;
clear;
close all;

% Unsharp masking and highboost filtering (course: laplaciankernel.m, slides 11-13).
%
%   f(x,y)      = original image
%   f_b(x,y)    = blurred image (Gaussian filter)
%   g_mask(x,y) = f(x,y) - f_b(x,y)          the MASK = the detail the blur removed
%   g(x,y)      = f(x,y) + k * g_mask(x,y)   the final image
%
%   k = 1  -> unsharp masking
%   k > 1  -> highboost filtering (edges boosted even more)
%   k = 0  -> the original image, unchanged
%
% Why it sharpens: next to an edge the blurred image is a little too bright on
% the dark side and a little too dark on the bright side. So the mask is
% NEGATIVE just before the edge and POSITIVE just after it. Adding it back
% makes the dark side darker and the bright side brighter: the edge overshoots
% on both sides (slide 12), which our eyes see as "sharper".
%
% WATCH OUT: the course computes mask = f - f_b on uint8 images. uint8 cannot
% hold negative numbers, so every negative mask value becomes 0 and only the
% bright half of each overshoot is kept. Converting to double first keeps both.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'cameraman.tif');

% ---------------------------------------------------------------------------
% The course code (uint8, exactly as typed in the Command Window).
I   = imread(imagePath);
I_g = fspecial('gaussian', [43 43], 7);   % 43 x 43 kernel, sigma 7: a strong blur
I_gf = imfilter(I, I_g, 'same');          % (same as f_b below)
f   = imread(imagePath);
f_b = imfilter(I, I_g, 'same');
mask = f - f_b;                           % uint8: negative values become 0 !
k = 1
g = f + k * mask;
k = 4.5;
g45 = f + k * mask;

fprintf('class of f, f_b, mask: %s, %s, %s\n', class(f), class(f_b), class(mask));
fprintf('uint8 mask: min %d, max %d, pixels clipped to 0: %.0f%%\n', ...
    min(mask(:)), max(mask(:)), 100 * mean(mask(:) == 0));

% The correct version: work in double, so the mask can go negative.
fd    = im2double(f);
fd_b  = im2double(f_b);
maskd = fd - fd_b;
fprintf('double mask: min %.3f, max %.3f (negative half kept), mean %.4f\n', ...
    min(maskd(:)), max(maskd(:)), mean(maskd(:)));

% imfilter 'same' pads with zeros, so near the border f_b is too dark, the
% mask is strongly positive there and g gets a bright frame.
fr_b = imfilter(fd, I_g, 'replicate');    % blur with replicate padding instead
mr   = fd - fr_b;
frame = true(size(f)); frame(11:end - 10, 11:end - 10) = false;
fprintf('mean mask in the outer 10-pixel frame: zero padding %.3f, replicate %.3f\n\n', ...
    mean(maskd(frame)), mean(mr(frame)));

% Figure 1: the course result, imshowpair(I, g, 'montage') for k = 1 and k = 4.5.
figure('Name', 'Course: imshowpair(I, g, "montage")');
subplot(2, 1, 1), imshowpair(I, g, 'montage');
title('k = 1 (unsharp masking): original | g = f + mask   (uint8, as in the course)');
subplot(2, 1, 2), imshowpair(I, g45, 'montage');
title('k = 4.5 (highboost): original | g = f + 4.5*mask   -> washed out, bright frame');

% ---------------------------------------------------------------------------
% Figure 2: slide 12 in numbers. A 1-D signal: flat, a ramp, flat.
x  = 1:120;
s  = [0.2 * ones(1, 50), linspace(0.2, 0.8, 20), 0.8 * ones(1, 50)];
g1 = fspecial('gaussian', [1 31], 5);                       % 1-D Gaussian
s_pad = [s(1) * ones(1, 15), s, s(end) * ones(1, 15)];      % replicate padding
s_b = conv(s_pad, g1, 'valid');
s_mask = s - s_b;
s_sharp = s + s_mask;

figure('Name', 'Slide 12: unsharp masking on a 1-D signal');
subplot(4, 1, 1), plot(x, s, 'b', 'LineWidth', 2); ylim([0 1]); grid on;
title('1. original signal');
subplot(4, 1, 2), plot(x, s, 'k--', x, s_b, 'b', 'LineWidth', 1.5); ylim([0 1]); grid on;
title('2. blurred signal (dashed = original): the corners get rounded');
subplot(4, 1, 3), plot(x, s_mask, 'r', 'LineWidth', 2); ylim([-0.15 0.15]); grid on;
title('3. unsharp mask = original - blurred: a dip before the ramp, a bump after it');
subplot(4, 1, 4), plot(x, s, 'k--', x, s_sharp, 'b', 'LineWidth', 1.5); ylim([0 1.05]); grid on;
title('4. sharpened = original + mask: undershoot at the bottom, overshoot at the top');

% ---------------------------------------------------------------------------
% Figure 3: the uint8 pitfall. Same formula, uint8 vs double.
% With double the mask is shown with [] so grey = 0, dark = negative, bright = positive.
g_ok   = fd + 1 * maskd;
g45_ok = fd + 4.5 * maskd;
figure('Name', 'uint8 vs double: the negative half of the mask');
subplot(2, 3, 1), imshow(mask, []);
title({'uint8 mask = f - f\_b', 'negatives clipped to 0 (black)'});
subplot(2, 3, 2), imshow(g45);
title({'uint8, k = 4.5 (course)', 'only brightened: washed out'});
subplot(2, 3, 3), imshow(mask(30:130, 90:190), []);
title('uint8 mask, zoom on the camera');
subplot(2, 3, 4), imshow(maskd, [-0.3 0.3]);
title({'double mask', 'grey = 0, dark = -, bright = +'});
subplot(2, 3, 5), imshow(min(max(g45_ok, 0), 1));
title({'double, k = 4.5', 'dark sides darker AND bright sides brighter'});
subplot(2, 3, 6), imshow(maskd(30:130, 90:190), [-0.3 0.3]);
title('double mask, zoom on the camera');

% ---------------------------------------------------------------------------
% Figure 4: the effect of k, done properly (double + replicate padding, so no
% bright frame). Bottom row zooms on the camera.
ks =[0 1 2 4.5];
rows = 30:130; cols = 90:190;
fig = figure('Name', 'Effect of k: unsharp masking (k = 1) and highboost (k > 1)');
for p = 1:numel(ks)
    gk = min(max(fd + ks(p) * mr, 0), 1);   % clip to 0..1 for display
    if ks(p) == 0
        name = 'original';
    elseif ks(p) == 1
        name = 'unsharp masking';
    else
        name = 'highboost';
    end
    fprintf('k = %-4g (%s): pixels clipped to 0 or 1: %.1f%%\n', ks(p), name, ...
        100 * mean(fd(:) + ks(p) * mr(:) < 0 | fd(:) + ks(p) * mr(:) > 1));
    subplot(2, 4, p), imshow(gk);
    hold on; rectangle('Position', [cols(1) rows(1) numel(cols) numel(rows)], 'EdgeColor', 'r'); hold off;
    title({sprintf('k = %g', ks(p)), name});
    subplot(2, 4, p + 4), imshow(gk(rows, cols));
    title('zoom (red box)');
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
