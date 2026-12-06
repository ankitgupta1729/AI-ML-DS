clc;
clear;
close all;

% Edge detection, part 2 (course EDGE_.m): choosing the THRESHOLD.
%
% [BW, threshold] = edge(I, method) also returns the threshold edge() picked
% automatically. You can pass your own to get more or fewer edges:
%   Sobel / Prewitt / Roberts:  ONE number.  pixel is an edge if its
%       gradient magnitude > threshold.  Higher threshold = fewer, stronger edges.
%   Canny: TWO numbers [low high] (hysteresis):
%       gradient > high          -> STRONG edge, always kept
%       low < gradient <= high   -> WEAK edge, kept only if it touches a strong
%                                   edge (so real edges stay connected lines)
%       gradient <= low          -> never an edge
%       If you give only the high value, low = 0.4 * high.
%       The automatic [low high] also has low = 0.4 * high.
%
% Fixes to the video:
%   edge(img2, 2*threshold];   -> ']' instead of ')' (Invalid expression)
%   edge(img2, 2*threshold)    -> works in MATLAB (method defaults to Sobel)
%                                 but Octave needs the method name, so here:
%   edge(img2, 'sobel', 2*threshold)   (identical result in MATLAB)

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
img2 = im2double(imread(fullfile(scriptFolder, '..', 'data', 'coins.png')));
% (im2double: see 20.m - keeps every method and threshold on the 0..1 scale)

% ---------------------------------------------------------------------------
% The course code.
[edg, threshold] = edge(img2);                    % default Sobel + its threshold
edg2 = edge(img2, 'sobel', 2 * threshold);        % twice as strict
[edg3, thr3] = edge(img2, 'canny');               % Canny + its [low high]
edg4 = edge(img2, 'canny', [0.0111 0.0912]);      % the course's own pair

fprintf('Sobel automatic threshold      : %.4f -> %5d edge pixels\n', threshold, nnz(edg));
fprintf('Sobel 2 * threshold            : %.4f -> %5d edge pixels (%.0f%% fewer)\n', ...
    2 * threshold, nnz(edg2), 100 * (1 - nnz(edg2) / nnz(edg)));
fprintf('Canny automatic [low high]     : [%.4f %.4f] -> %5d edge pixels\n', thr3, nnz(edg3));
fprintf('   low / high = %.2f (Canny always uses low = 0.4 * high by default)\n', thr3(1) / thr3(2));
fprintf('   (MATLAB prints [0.0312 0.0781] in the video; Octave''s Canny smooths\n');
fprintf('    slightly differently, so its numbers are a little different)\n');
fprintf('Canny course pair [0.0111 0.0912] ->     %5d edge pixels\n\n', nnz(edg4));

% Figure 1: Sobel with the automatic and the doubled threshold.
figure('Name', 'Sobel: automatic vs 2 * threshold');
subplot(1, 3, 1), imshow(img2), title('img2 = coins.png');
subplot(1, 3, 2), imshow(edg);
title({'[edg, threshold] = edge(img2)', sprintf('threshold = %.4f', threshold), sprintf('%d edge pixels', nnz(edg))});
subplot(1, 3, 3), imshow(edg2);
title({'edge(img2, ''sobel'', 2*threshold)', sprintf('threshold = %.4f, %d edge pixels', 2 * threshold, nnz(edg2)), ...
       'only the strongest edges: circles break up'});

% Figure 2: the course's imshowpair(edg2, edg3, 'montage').
figure('Name', 'imshowpair(edg2, edg3, "montage")');
imshowpair(edg2, edg3, 'montage');
title('Sobel 2 * threshold (left): broken outlines      Canny (right): full outlines + coin details');

% ---------------------------------------------------------------------------
% Figure 3: one threshold (Sobel) - more threshold, fewer edges.
factors = [0.5 1 2 3];
fprintf('Sobel threshold sweep:\n');
figure('Name', 'Sobel: the threshold controls how many edges');
for p = 1:numel(factors)
    E = edge(img2, 'sobel', factors(p) * threshold);
    fprintf('  %.1f x threshold = %.4f -> %5d edge pixels\n', factors(p), factors(p) * threshold, nnz(E));
    subplot(1, 4, p), imshow(E);
    title({sprintf('%.1f x threshold = %.3f', factors(p), factors(p) * threshold), ...
           sprintf('%d edge pixels', nnz(E))});
end

% ---------------------------------------------------------------------------
% Figure 4: Canny's two thresholds (hysteresis).
% Top row: fix HIGH, change LOW  -> how far weak edges are allowed to extend.
%   On these coins it changes little: nearly every weak edge already touches a
%   strong one, so raising LOW only trims a few short weak pieces.
% Bottom row: fix the ratio, change HIGH -> how many strong "seeds" there are.
%   This is the threshold that really decides how many edges you get.
h = thr3(2);
fprintf('\nCanny hysteresis (high = %.4f fixed, low changes):\n', h);
fig = figure('Name', 'Canny: low and high thresholds (hysteresis)');
lows = [0.1 0.4 0.99];
lowNames = {'low = 0.1 x high: more weak edges allowed', ...
            'low = 0.4 x high (default)', ...
            'low = 0.99 x high: almost only strong edges'};
for p = 1:3
    E = edge(img2, 'canny', [lows(p) * h, h]);
    fprintf('  [%.4f %.4f] -> %5d edge pixels\n', lows(p) * h, h, nnz(E));
    subplot(2, 3, p), imshow(E);
    title({sprintf('[%.3f %.3f]', lows(p) * h, h), lowNames{p}, sprintf('%d px', nnz(E))});
end
highs = [0.5 1 2.5];
fprintf('Canny, both thresholds scaled (low = 0.4 x high):\n');
for p = 1:3
    hh = highs(p) * h;
    E = edge(img2, 'canny', [0.4 * hh, hh]);
    fprintf('  [%.4f %.4f] -> %5d edge pixels\n', 0.4 * hh, hh, nnz(E));
    subplot(2, 3, 3 + p), imshow(E);
    title({sprintf('[%.3f %.3f] (%.1f x default)', 0.4 * hh, hh, highs(p)), ...
           sprintf('%d px', nnz(E))});
end

% The course's edg4 next to the default Canny, as numbers.
fprintf('\ncourse edg4 = edge(img2, ''canny'', [0.0111 0.0912]):\n');
fprintf('  high 0.0912 > default %.4f -> fewer strong seeds\n', thr3(2));
fprintf('  low  0.0111 < default %.4f -> weak edges reach further from each seed\n', thr3(1));
fprintf('  net effect: %d edge pixels vs %d with the defaults\n', nnz(edg4), nnz(edg3));
fprintf('  (the high value matters most: edge(img2,''canny'',0.0912) alone gives %d)\n', ...
    nnz(edge(img2, 'canny', 0.0912)));

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
