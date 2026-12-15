clc;
clear;
close all;

% Morphological operations 2: types of structuring elements (course
% morphology_basics.m, second part).
%
% The structuring element (SE) is the "probe" that erosion/dilation slide
% over the image. Its SHAPE and SIZE decide the result:
%   strel('rectangle', [m n])  m x n block of ones
%   strel('square', w)         w x w block   (same as rectangle [w w])
%   strel('diamond', r)        |x| + |y| <= r   -> (2r+1) x (2r+1), a rotated square
%   strel('disk', r)           x^2 + y^2 <= r^2 (round)
%   strel('sphere', r)         x^2 + y^2 + z^2 <= r^2: a 3-D BALL, meant for 3-D
%                              (volume) images
%   strel('line', len, deg)    a line of len pixels at angle deg
%   strel('octagon', r), strel('arbitrary', M) for any 0/1 matrix M
%
% Erosion keeps a white pixel only if the WHOLE SE, centred on it, fits in
% white. So the image's white parts shrink by the SE's "radius", things
% smaller than the SE vanish, and holes grow into the SE's SHAPE (a square
% SE makes square holes, a diamond SE diamond holes, a round SE round ones).
%
% Notes:
%   * 'sphere' does not exist in Octave. On a 2-D image only the middle slice
%     of the ball (z = 0) matters - the rest falls outside the image - so the
%     result equals eroding with the disk x^2 + y^2 <= r^2. This script uses
%     strel('sphere', r) when it exists and that slice otherwise.
%   * strel('square', 10): an EVEN size has no centre pixel, so the SE sits
%     half a pixel off-centre and the result shifts by one pixel.
%   * "imshow(~BW)" in the video fails because BW does not exist in this
%     script (it belongs to imbinarize_.m); the image here is "binary".
%   * Do not call the result "erode": it hides the meaning, and in other
%     scripts open / close names break built-in functions (see 22.m).

pkg load image

% ---------------------------------------------------------------------------
% The same test image as 22.m (the "gap" line changes nothing, see 22.m).
img = zeros(100, 100);
img(30:70, 30:70) = 1;          % large square, 41 x 41
img(48:52, 48:52) = 0;          % 5 x 5 hole
img(20:25, 20:25) = 1;          % 6 x 6 spot
binary = im2bw(img);            % MATLAB today: imbinarize(img)

% Structuring elements from the video (+ the sphere slices).
sphereSE = @(r) strel('arbitrary', ...
    (repmat((-r:r)', 1, 2*r + 1).^2 + repmat(-r:r, 2*r + 1, 1).^2) <= r^2);
SEs = cell(6, 2);
SEs(1, :) = {strel('rectangle', [5 5]),   'rectangle [5 5]'};
SEs(2, :) = {strel('rectangle', [15 15]), 'rectangle [15 15]'};
SEs(3, :) = {strel('square', 10),         'square 10'};
SEs(4, :) = {strel('diamond', 10),        'diamond 10'};
radii = [10 3];
for k = 1:2
    try
        SEs(4 + k, :) = {strel('sphere', radii(k)), sprintf('sphere %d', radii(k))};
    catch
        SEs(4 + k, :) = {sphereSE(radii(k)), sprintf('sphere %d (2-D slice)', radii(k))};
    end
end

spot = false(100); spot(20:25, 20:25) = true;
hole = false(100); hole(48:52, 48:52) = true;
fprintf('original: %d white pixels (square 41x41 minus 5x5 hole, plus 6x6 spot)\n\n', nnz(binary));
fprintf('%-24s  SE size   SE px   white after erosion   spot survives?\n', 'SE');
ero = cell(1, 6);
for k = 1:6
    nh = getnhood(SEs{k, 1});
    nh2 = nh(:, :, ceil(end / 2));               % middle slice (2-D SEs: itself)
    ero{k} = imerode(binary, strel('arbitrary', nh2));
    yn = {'no', 'yes'};
    fprintf('%-24s  %-8s  %5d   %10d            %s\n', SEs{k, 2}, mat2str(size(nh2)), nnz(nh2), ...
        nnz(ero{k}), yn{1 + any(ero{k}(spot))});
end
fprintf(['\nthe 6 x 6 spot survives only rectangle [5 5]: every other SE is too big to\n' ...
         'fit inside it. The bigger the SE, the more of the square disappears.\n']);

% ---------------------------------------------------------------------------
% Figure 1: what each SE looks like (white = 1), all drawn on the same
% 23 x 23 black canvas so their sizes can be compared.
figure('Name', 'The structuring elements (same scale)');
for k = 1:6
    nh = getnhood(SEs{k, 1});
    nh2 = nh(:, :, ceil(end / 2));
    canvas = zeros(23);
    r0 = floor((23 - size(nh2, 1)) / 2); c0 = floor((23 - size(nh2, 2)) / 2);
    canvas(r0 + (1:size(nh2, 1)), c0 + (1:size(nh2, 2))) = nh2;
    subplot(2, 3, k);
    imagesc(canvas, [0 1]); axis image; colormap(gray);
    set(gca, 'XTick', [], 'YTick', []);
    title({SEs{k, 2}, sprintf('%d x %d, %d ones', size(nh2), nnz(nh2))});
end

% ---------------------------------------------------------------------------
% Figure 2: the course's erosions. The red dashed box is the original square.
figure('Name', 'imerode(binary, SE) with each SE');
for k = 1:6
    subplot(2, 3, k), imshow(ero{k});
    hold on; rectangle('Position', [29.5 29.5 41 41], 'EdgeColor', 'r', 'LineStyle', '--'); hold off;
    title({['imerode, ' SEs{k, 2}], sprintf('%d white pixels', nnz(ero{k}))});
end

% ---------------------------------------------------------------------------
% Figure 3: why the hole takes the SE's shape. Dilating ONE white pixel draws
% the SE itself; eroding white around a black point grows the black point
% into the same shape. (Here: a single black pixel in a white field.)
dot = true(41); dot(21, 21) = false;
figure('Name', 'Erosion grows a black point into the SE shape');
for k = 1:6
    nh = getnhood(SEs{k, 1});
    E = imerode(dot, strel('arbitrary', nh(:, :, ceil(end / 2))));
    subplot(2, 3, k), imshow(E);
    title({SEs{k, 2}, 'one black pixel after erosion'});
end

% ---------------------------------------------------------------------------
% Figure 4: SE size matters as much as shape. Same image, disks of growing
% radius, and line SEs (they only shrink along their own direction).
fig = figure('Name', 'SE size and line SEs');
rs = [2 5 10];
for k = 1:3
    E = imerode(binary, strel('disk', rs(k), 0));
    subplot(2, 3, k), imshow(E);
    title({sprintf('imerode, disk %d', rs(k)), sprintf('%d white pixels', nnz(E))});
end
angles = [0 90 45];
for k = 1:3
    E = imerode(binary, strel('line', 15, angles(k)));
    subplot(2, 3, 3 + k), imshow(E);
    title({sprintf('imerode, line 15 at %d deg', angles(k)), 'shrinks only along the line'});
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
