clc;
clear;
close all;

% Adaptive histogram equalization (course adaptive_histeq.m).
%
% histeq uses ONE mapping for the whole image, built from the global histogram.
% adapthisteq (CLAHE = Contrast Limited Adaptive Histogram Equalization) splits
% the image into 8 x 8 tiles and equalizes each tile with its own histogram, so
% dark areas and bright areas each get their own contrast boost. Each tile's
% histogram is clipped first (ClipLimit 0.01) so flat areas such as the road or
% the sky don't get their noise blown up. Pixels between tile centres blend the
% 4 nearest tile mappings (bilinear interpolation), so no tile edges are visible.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'nyc.jpg');

img = imread(imagePath); % uint8 RGB

% Grayscale version. The course uses im2gray; Octave doesn't have it, and for
% an RGB image im2gray is the same as rgb2gray (0.2989 R + 0.5870 G + 0.1140 B).
img_gray = rgb2gray(img); % uint8, rows x cols

% ---------------------------------------------------------------------------
% Simple histogram of the grayscale image.
[hx, hy] = hist(im2double(img_gray(:)), 256);

% ---------------------------------------------------------------------------
% Adaptive histogram equalization: Iadp = adapthisteq(img_gray).
% MATLAB has adapthisteq; Octave's image package doesn't, so the same CLAHE
% steps (MATLAB defaults: 8 x 8 tiles, ClipLimit 0.01, 256 bins, uniform) are
% written out below.
if exist('adapthisteq')
    Iadp = adapthisteq(img_gray);
else
    numTiles  = [8 8];
    clipLimit = 0.01;
    numBins   = 256;

    [rows, cols] = size(img_gray);

    % Pad (mirror) the image so it splits into whole tiles.
    tileSize = ceil([rows cols] ./ numTiles);
    padded = padarray(img_gray, tileSize .* numTiles - [rows cols], 'symmetric', 'post');
    pixelsPerTile = prod(tileSize);

    % Clip limit in pixel counts, as MATLAB computes it.
    minClip  = ceil(pixelsPerTile / numBins);
    clipBins = minClip + round(clipLimit * (pixelsPerTile - minClip));

    % 1) One mapping (look-up table) per tile: lut(ti, tj, v+1) = new value of v.
    lut = zeros(numTiles(1), numTiles(2), numBins);
    for ti = 1:numTiles(1)
        for tj = 1:numTiles(2)
            r = (ti - 1) * tileSize(1) + (1:tileSize(1));
            c = (tj - 1) * tileSize(2) + (1:tileSize(2));
            tile = padded(r, c);

            % Histogram of this tile (counts of the values 0..255).
            counts = accumarray(double(tile(:)) + 1, 1, [numBins 1]);

            % Clip the tall bars and share the cut-off excess equally over all bins.
            excess = sum(max(counts - clipBins, 0));
            counts = min(counts, clipBins) + excess / numBins;

            % Cumulative histogram scaled to 0..1 = the equalizing mapping.
            lut(ti, tj, :) = min(cumsum(counts) / pixelsPerTile, 1);
        end
    end

    % 2) Each pixel blends the mappings of the 4 nearest tile centres.
    % Position of each row/column in "tile units": tile k's centre is at k.
    y = ((1:rows)' - 0.5) / tileSize(1) + 0.5;
    x = ((1:cols)  - 0.5) / tileSize(2) + 0.5;
    y = min(max(y, 1), numTiles(1)); % edge pixels use the edge tile only
    x = min(max(x, 1), numTiles(2));
    i0 = min(floor(y), numTiles(1) - 1);  i1 = i0 + 1;  wy = y - i0;
    j0 = min(floor(x), numTiles(2) - 1);  j1 = j0 + 1;  wx = x - j0;

    % Broadcast rows (column vectors) against columns (row vectors).
    v = double(img_gray) + 1;
    L = @(i, j) lut(sub2ind(size(lut), repmat(i, 1, cols), repmat(j, rows, 1), v));
    out = (1 - wy) .* (1 - wx) .* L(i0, j0) + (1 - wy) .* wx .* L(i0, j1) + ...
          wy .* (1 - wx) .* L(i1, j0) + wy .* wx .* L(i1, j1);

    Iadp = im2uint8(out); % same class as the input, like MATLAB
end

% Histogram of the adaptive equalized image.
[hxa, hya] = hist(im2double(Iadp(:)), 256);

% Normalized histogram of Iadp: divide the counts by the number of pixels so
% the bars add up to 1. (Grayscale, so c = 1 and w*h is the pixel count.)
[w, h, c] = size(Iadp);
nhxa = hxa ./ (w * h);

% (EdgeColor 'none' removes the bar outlines so the colours show.)
figure('Name', 'Histograms');
subplot(1, 3, 1), set(bar(hy, hx, 'k'), 'EdgeColor', 'none'), title('Grayscale image');
xlabel('intensity'), ylabel('number of pixels'), xlim([0 1]);
subplot(1, 3, 2), set(bar(hya, hxa, 'red'), 'EdgeColor', 'none'), title('Adaptive equalized (adapthisteq)');
xlabel('intensity'), ylabel('number of pixels'), xlim([0 1]);
subplot(1, 3, 3), set(bar(hya, nhxa, 'black'), 'EdgeColor', 'none'), title('Normalized, adapthisteq');
xlabel('intensity'), ylabel('fraction of pixels'), xlim([0 1]);

% ---------------------------------------------------------------------------
% Grayscale vs adaptive equalized, side by side.
figure('Name', 'Grayscale (left) vs adapthisteq (right)');
imshowpair(img_gray, Iadp, 'montage');
title('Grayscale (left)  vs  adapthisteq (right)');

% ---------------------------------------------------------------------------
% Compare with global histogram equalization.
% Octave's histeq returns double, MATLAB returns uint8: im2uint8 matches MATLAB.
Ieq = im2uint8(histeq(img_gray));

% montage of 3 images fills a 2 x 2 grid; the 4th cell stays black (as in MATLAB).
% Octave's montage takes the images stacked along dimension 4, not a cell array.
fig = figure('Name', 'Grayscale | histeq | adapthisteq');
montage(cat(4, img_gray, Ieq, Iadp));
title('top: grayscale, histeq     bottom: adapthisteq');

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
