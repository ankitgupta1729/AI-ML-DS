clc;
clear;
close all;

% Laplacian filter (second-order derivative) and sharpening
% (course laplaciankernel.m + slides: Laplacian kernels, unsharp masking).
%
% smoothing  = low-pass filtering  (average / Gaussian: neighbours ADDED up)
% sharpening = high-pass filtering (derivative: neighbours SUBTRACTED)
%
% The Laplacian is the second derivative: how much a pixel differs from the
% average of its neighbours.
%   del2 f(x,y) = f(x+1,y) + f(x-1,y) + f(x,y+1) + f(x,y-1) - 4 f(x,y)
% Kernel weights add up to 0, so:
%   flat area (all pixels equal)     -> 0      (grey when shown with [])
%   steady slope (constant gradient) -> 0
%   start/end of an edge             -> a + / - pair (bright / dark line)
% So the Laplacian output is an "edge map". Adding it back to the image makes
% edges overshoot on both sides, which looks sharper.
% (The course lists it under non-linear filters, but the Laplacian itself is a
% convolution, i.e. a linear filter; the median filter is the non-linear one.)

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'cameraman.tif');

% ---------------------------------------------------------------------------
% The course code.
I = im2double(imread(imagePath));

% Standard Laplacian kernel (4-connectivity), centre positive.
laplacian_kernel = [0 -1 0; -1 4 -1; 0 -1 0];

laplacian_result = conv2(I, laplacian_kernel, 'same');

fprintf('laplacian_kernel = [0 -1 0; -1 4 -1; 0 -1 0], sum of weights = %d\n', sum(laplacian_kernel(:)));
fprintf('laplacian_result: min %.3f, max %.3f, mean %.4f (about 0: the + and - sides of each edge cancel)\n', ...
    min(laplacian_result(:)), max(laplacian_result(:)), mean(laplacian_result(:)));
fprintf('pixels with |Laplacian| < 0.02 (flat): %.0f%%\n\n', 100 * mean(abs(laplacian_result(:)) < 0.02));

figure('Name', 'Laplacian (course)');
subplot(1, 2, 1), imshow(I), title('Original Image');
subplot(1, 2, 2), imshow(laplacian_result, []);
title({'Laplacian Output (shown with [])', 'grey = 0 (flat), bright/dark = edges'});

% ---------------------------------------------------------------------------
% Figure 2: why. A 1-D signal: flat dark, a sudden step, flat, a slow ramp,
% flat bright. The 1-D Laplacian kernel [-1 2 -1] (same sign as the course).
f = [0.2 * ones(1, 15), 0.6 * ones(1, 15), linspace(0.6, 0.9, 15), 0.9 * ones(1, 15)];
x = 1:numel(f);
lap1 = conv(f, [-1 2 -1], 'same');
lap1([1 end]) = 0;                       % ignore the zero-padding at the ends
sharp1 = f + lap1;

figure('Name', 'What the Laplacian responds to (1-D)');
subplot(3, 1, 1);
plot(x, f, 'k-o', 'MarkerSize', 3); ylim([0 1.2]); grid on;
title('signal: flat | sudden STEP | flat | slow RAMP | flat');
subplot(3, 1, 2);
stem(x, lap1, 'r', 'filled', 'MarkerSize', 3); ylim([-0.5 0.5]); grid on;
title({'Laplacian = 2 f(x) - f(x-1) - f(x+1)', ...
       '0 on flat parts AND on the steady ramp; a big +/- pair at the sudden step'});
subplot(3, 1, 3);
plot(x, f, 'Color', [0.7 0.7 0.7]); hold on;
plot(x, sharp1, 'b-o', 'MarkerSize', 3); hold off; ylim([0 1.2]); grid on;
legend('original', 'original + Laplacian', 'Location', 'northwest');
title('sharpened: the edge overshoots on both sides, so it looks crisper');

% ---------------------------------------------------------------------------
% Figure 3: the four kernels from the slide, and sharpening with each.
% Centre NEGATIVE kernel -> subtract the result to sharpen: g = I - lap
% Centre POSITIVE kernel -> add the result to sharpen:      g = I + lap
% (both give the same g; the 8-neighbour versions also use the diagonals,
% so they find more edge and sharpen more.)
kernels = {[0 1 0; 1 -4 1; 0 1 0], '4-neighbour, centre -4';
           [1 1 1; 1 -8 1; 1 1 1], '8-neighbour, centre -8';
           [0 -1 0; -1 4 -1; 0 -1 0], '4-neighbour, centre +4 (course)';
           [-1 -1 -1; -1 8 -1; -1 -1 -1], '8-neighbour, centre +8'};
fprintf('kernel                            sharpen with   max |g - I|\n');
figure('Name', 'The four Laplacian kernels and sharpening');
for p = 1:4
    K = kernels{p, 1};
    lap = conv2(I, K, 'same');
    c = sign(K(2, 2));                    % -1 for centre negative, +1 for positive
    g = I + c * lap;                      % sharpened image
    if c < 0, op = 'I - lap'; else, op = 'I + lap'; end
    fprintf('%-33s %-14s %.3f\n', kernels{p, 2}, op, max(abs(g(:) - I(:))));

    subplot(2, 4, p);
    imshow(lap, []);
    title({mat2str(K), kernels{p, 2}});
    subplot(2, 4, p + 4);
    imshow(min(max(g, 0), 1));            % clip to 0..1 for display
    title(sprintf('sharpened: g = %s', op));
end

% ---------------------------------------------------------------------------
% Figure 4: unsharp masking and highboost filtering (last slide).
%   1. blur the original
%   2. mask = original - blurred   (what the blur removed = the detail)
%   3. g = original + k * mask     (k = 1 unsharp masking, k > 1 highboost)
blurred = imfilter(I, fspecial('gaussian', [9 9], 3), 'replicate');
mask = I - blurred;
unsharp   = I + 1 * mask;
highboost = I + 3 * mask;
fprintf('\nunsharp masking: mask range %.3f .. %.3f (mean %.4f)\n', min(mask(:)), max(mask(:)), mean(mask(:)));

% A zoom on the camera makes the difference easy to see.
rows = 30:130; cols = 90:190;
fig = figure('Name', 'Unsharp masking and highboost filtering');
imgs   = {I, blurred, mask, unsharp, highboost};
titles = {{'1. original', ''}, {'2. blurred', 'Gaussian 9x9, sigma 3'}, ...
          {'3. mask =', 'original - blurred'}, {'4. original + mask', 'k = 1: unsharp masking'}, ...
          {'5. original + 3*mask', 'k = 3: highboost'}};
for p = 1:5
    subplot(2, 5, p);
    if p == 3
        imshow(imgs{p}, []);
    else
        imshow(min(max(imgs{p}, 0), 1));
    end
    title(titles{p});
    hold on; rectangle('Position', [cols(1) rows(1) numel(cols) numel(rows)], 'EdgeColor', 'r'); hold off;
    subplot(2, 5, p + 5);
    if p == 3
        imshow(imgs{p}(rows, cols), []);
    else
        imshow(min(max(imgs{p}(rows, cols), 0), 1));
    end
    title('zoom (red box)');
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
