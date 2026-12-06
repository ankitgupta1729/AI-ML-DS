clc;
clear;
close all;

% Edge detection, part 1 (course EDGE_.m): edge() with its methods.
%
% An EDGE is where the brightness changes quickly. edge(I, method) returns a
% LOGICAL image: true (white) on edge pixels, false (black) everywhere else.
%   'sobel'   (default) gradient with 3 x 3 Sobel kernels, then a threshold
%   'prewitt' same idea, Prewitt kernels (no extra weight on the centre row)
%   'roberts' gradient with tiny 2 x 2 diagonal kernels: thin, noise-sensitive
%   'log'     Laplacian of Gaussian: blur, 2nd derivative, keep zero crossings
%   'canny'   blur + gradient + thinning + TWO thresholds (hysteresis): strong
%             edges, plus weak edges only where they connect to strong ones.
%             Finds the most edges - including texture you may not want.
% Sobel/Prewitt/Roberts:  gradient magnitude = sqrt(Gx^2 + Gy^2) > threshold
% If you do not give a threshold, edge() picks one from the image.
%
% Errors from the video: imshow(EDGE) fails (MATLAB is case sensitive, the
% variable is edg), and imshow(edge) calls the function edge with no input.
% 'hold on' is not needed: each imshow simply replaces the previous image.

pkg load image

% Resolve the image paths from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
dataFolder = fullfile(scriptFolder, '..', 'data');

% ---------------------------------------------------------------------------
% The course code. The crack photo is DeepCrack train_img/11134-2.jpg.
% im2double first: Octave's edge(..., 'roberts') picks its automatic
% threshold on the 0..255 scale for uint8 input and then finds NO edges on
% this image; on a 0..1 double image every method works (MATLAB converts
% internally, so the results are the same there).
img = im2double(rgb2gray(imread(fullfile(dataFolder, 'crack.jpg'))));   % MATLAB: im2gray
edg   = edge(img);                 % default = Sobel
edg_s = edge(img, 'sobel');
edg_C = edge(img, 'canny');

img2 = im2double(imread(fullfile(dataFolder, 'coins.png')));

fprintf('crack image %d x %d, edge() returns a %s image\n', size(img), class(edg));
fprintf('default edge(img) is Sobel: identical to edge(img,''sobel''): %d\n\n', isequal(edg, edg_s));

% Figure 1: the crack, as in the video.
figure('Name', 'Crack: edge(img), sobel, canny');
subplot(2, 2, 1), imshow(img), title('img (DeepCrack 11134-2, grey)');
subplot(2, 2, 2), imshow(edg), title({'edg = edge(img)', 'default = Sobel'});
subplot(2, 2, 3), imshow(edg_s), title('edg\_s = edge(img, ''sobel'')');
subplot(2, 2, 4), imshow(edg_C);
title({'edg\_C = edge(img, ''canny'')', 'every grain of concrete becomes an "edge"'});

% ---------------------------------------------------------------------------
% Figure 2: coins.png with all five methods.
methods = {'sobel', 'prewitt', 'roberts', 'log', 'canny'};
fprintf('method     threshold used      edge pixels (coins)\n');
figure('Name', 'coins.png: all edge methods');
subplot(2, 3, 1), imshow(img2), title('img2 = coins.png');
for p = 1:numel(methods)
    [E, t] = edge(img2, methods{p});
    fprintf('%-8s   %-18s  %5.2f%%\n', methods{p}, mat2str(t, 3), 100 * mean(E(:)));
    subplot(2, 3, p + 1), imshow(E);
    title(sprintf('edge(img2, ''%s'')', methods{p}));
end
fprintf('(canny has two thresholds [low high]: the hysteresis pair)\n\n');

% ---------------------------------------------------------------------------
% Figure 3: what the Sobel method does inside edge().
% Gx responds to left-right changes (vertical edges), Gy to up-down changes.
sx = [-1 0 1; -2 0 2; -1 0 1];      % Sobel kernel for x
sy = sx';                           % and for y
Gx = imfilter(img2, sx, 'replicate');
Gy = imfilter(img2, sy, 'replicate');
G  = sqrt(Gx.^2 + Gy.^2);           % gradient magnitude = edge strength
[Es, ts] = edge(img2, 'sobel');
fprintf('Sobel on coins: gradient magnitude %.2f .. %.2f, automatic threshold %.3f\n', ...
    min(G(:)), max(G(:)), ts);

figure('Name', 'Inside Sobel: Gx, Gy, magnitude, threshold');
subplot(2, 3, 1), imshow(img2), title('coins');
subplot(2, 3, 2), imshow(Gx, []);
title({'Gx = filter with [-1 0 1; -2 0 2; -1 0 1]', 'left/right sides of the coins'});
subplot(2, 3, 3), imshow(Gy, []);
title({'Gy = filter with the transpose', 'top/bottom sides of the coins'});
subplot(2, 3, 4), imshow(G, []);
title({'magnitude sqrt(Gx^2 + Gy^2)', 'bright = strong edge'});
subplot(2, 3, 5), imshow(G > 4 * ts), title({'G > threshold', '(before thinning)'});
subplot(2, 3, 6), imshow(Es), title({'edge(img2, ''sobel'')', 'thresholded + thinned to 1 pixel'});
% (edge() scales the magnitude differently from this plain sqrt, so the same
% cut is G > 4*thresh here; the shape is what matters.)

% ---------------------------------------------------------------------------
% How good is each method on the crack? DeepCrack provides a hand-drawn
% ground truth (train_lab/11134-2.png). Two scores:
%   on crack  = % of edge pixels that are on (within 3 px of) the real crack
%               (high = little texture noise)
%   found     = % of the real crack that has an edge pixel within 3 px
%               (high = the crack is not missed)
label = imread(fullfile(dataFolder, 'crack_label.png')) > 0;
near  = imdilate(label, strel('disk', 3, 0));
fprintf('\ncrack ground truth covers %.1f%% of the image\n', 100 * mean(label(:)));
fprintf('method                       edge pixels   on crack   found\n');
tests = [methods, {'canny tuned'}];
results = cell(1, numel(tests));
for p = 1:numel(tests)
    if p <= numel(methods)
        E = edge(img, methods{p});
    else
        E = edge(img, 'canny', [0.1 0.25], 2);   % higher thresholds, sigma 2
    end
    results{p} = E;
    onCrack = 100 * nnz(E & near) / max(nnz(E), 1);
    found   = 100 * nnz(imdilate(E, strel('disk', 3, 0)) & label) / nnz(label);
    fprintf('%-28s  %6.2f%%     %4.0f%%     %4.0f%%\n', tests{p}, 100 * mean(E(:)), onCrack, found);
end
fprintf('canny tuned = edge(img, ''canny'', [0.1 0.25], 2)\n');

% Figure 4: green = edge pixel on the real crack, red = edge pixel elsewhere
% (texture noise), dark blue = the ground-truth crack.
fig = figure('Name', 'Crack: edges vs the ground truth');
show = [1 5 6];                     % sobel, canny, canny tuned
subplot(2, 2, 1), imshow(label), title({'ground truth (hand-drawn)', 'DeepCrack train\_lab/11134-2.png'});
for k = 1:3
    E = results{show(k)};
    ov = zeros([size(img) 3]);
    ov(:,:,3) = 0.35 * label;
    ov(:,:,2) = E & near;
    ov(:,:,1) = E & ~near;
    subplot(2, 2, k + 1), imshow(ov);
    title({tests{show(k)}, sprintf('green = on crack (%.0f%%), red = noise', ...
        100 * nnz(E & near) / max(nnz(E), 1))});
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
