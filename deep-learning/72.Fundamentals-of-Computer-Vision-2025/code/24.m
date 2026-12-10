clc;
clear;
close all;

% regionprops (course regionprops_lec.m): measuring the objects in a binary image.
%
%   BW = ~imbinarize(img_gray)   crack = dark -> after ~ the crack is WHITE
%                                (regionprops measures the white objects)
%   CC = bwconncomp(BW, 8)       finds the CONNECTED COMPONENTS: groups of white
%                                pixels that touch. 8 = diagonal neighbours also
%                                count as touching (4 = only up/down/left/right).
%                                CC.NumObjects = how many objects were found.
%   stats = regionprops(CC, 'Area', 'Perimeter', 'Centroid', 'BoundingBox')
%       Area         number of pixels in the object
%       Perimeter    length of its outline (pixels)
%       Centroid     [x y] centre of mass
%       BoundingBox  [x y width height] of the smallest box around it
%                    (x, y = top-left corner, at half-pixel positions: 0.5, 1.5 ...)
%   bwareaopen(BW, P)  removes every object with FEWER than P pixels
%                      ("area opening"): the quick way to drop small specks.
%
% Notes on the course code:
%   * regionprops(..., 'table') returns a MATLAB table; Octave has no tables,
%     so here stats is a struct array: [stats.Area] instead of reg.Area,
%     vertcat(stats.BoundingBox) instead of reg.BoundingBox. The numbers are
%     the same. (MATLAB accepts both regionprops('table', CC, ...) and
%     regionprops(CC, 'table', ...).)
%   * rectangle('FaceColor', 'r', ...) FILLS each box with red and hides the
%     image (the course's first, all-red figure); 'EdgeColor', 'r' draws only
%     the outline. Draw the boxes after imshow + hold on.
%   * bwareaopen keeps objects with >= P pixels, so bwareaopen(BW, 195) still
%     keeps the 195-pixel object; 310 removes it (and the 308-pixel one).

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
dataFolder = fullfile(scriptFolder, '..', 'data');

% ---------------------------------------------------------------------------
% The course code.
img = imread(fullfile(dataFolder, 'crack.jpg'));      % DeepCrack train_img/11134-2.jpg
img_gray = rgb2gray(img);                              % MATLAB: im2gray(img)
BW = imbinarize(img_gray);
BW = ~BW;                                              % crack -> white
bwconn = bwconncomp(BW, 8);
reg = regionprops(bwconn, 'Area', 'Perimeter', 'Centroid', 'BoundingBox');

areas = [reg.Area];
bbox  = vertcat(reg.BoundingBox);                      % one row per object
cents = vertcat(reg.Centroid);
fprintf('bwconn.NumObjects = %d objects (8-connected)\n', bwconn.NumObjects);
fprintf('max(Area) = %d pixels, min(Area) = %d pixel\n', max(areas), min(areas));
[sa, order] = sort(areas, 'descend');
fprintf('sort(Area, ''descend''), first 8: %s\n', mat2str(sa(1:8)));
fprintf('objects of 1..5 pixels (specks): %d of %d\n', nnz(areas <= 5), numel(areas));
cc4 = bwconncomp(BW, 4);
fprintf('with 4-connectivity instead: %d objects (diagonal touches no longer join)\n\n', cc4.NumObjects);

fprintf('the 5 biggest objects:\n  #   Area  Perimeter   Centroid [x y]    BoundingBox [x y w h]\n');
for k = 1:5
    i = order(k);
    fprintf('%3d  %5d   %7.1f    [%5.1f %5.1f]   %s\n', i, reg(i).Area, reg(i).Perimeter, ...
        reg(i).Centroid, mat2str(reg(i).BoundingBox));
end

% Figure 1: binarize and invert.
figure('Name', 'imbinarize, then ~BW');
subplot(1, 3, 1), imshow(img_gray), title('img\_gray');
subplot(1, 3, 2), imshow(~BW), title({'imbinarize(img\_gray)', 'crack = black'});
subplot(1, 3, 3), imshow(BW), title({'BW = ~BW', 'crack = white: the objects to measure'});

% Figure 2: the course's two rectangle versions.
figure('Name', 'Bounding boxes: FaceColor vs EdgeColor');
subplot(1, 2, 1), imshow(img_gray); hold on;
% MATLAB: rectangle('FaceColor', 'r', 'Position', bbox(i, :), 'LineWidth', 5);
% Octave does not paint a rectangle's face over an image, so the same filled
% box is drawn with patch (corners of [x y w h]).
for i = 1:size(bbox, 1)
    b = bbox(i, :);
    patch(b(1) + [0 b(3) b(3) 0], b(2) + [0 0 b(4) b(4)], 'r', 'EdgeColor', 'k');
end
hold off;
title({'rectangle(''FaceColor'', ''r'', ...)', 'boxes FILLED: the image disappears'});
subplot(1, 2, 2), imshow(img_gray); hold on;
for i = 1:size(bbox, 1)
    rectangle('EdgeColor', 'r', 'Position', bbox(i, :), 'LineWidth', 1);
end
hold off;
title({sprintf('rectangle(''EdgeColor'', ''r'', ...): %d boxes', size(bbox, 1)), ...
       'the 2 big crack boxes cover almost the whole image'});

% Figure 3: how big are the objects? Most are 1-pixel specks.
figure('Name', 'Object areas');
subplot(1, 2, 1);
bar(sa(1:20), 'FaceColor', [0.3 0.5 0.8]); grid on;
xlabel('object rank (biggest first)'); ylabel('Area (pixels)');
title({'the 20 biggest objects', 'two crack pieces (5833, 5174), then a sharp drop'});
subplot(1, 2, 2);
semilogy(sa, 'k.-'); grid on; hold on;
plot([1 numel(sa)], [195 195], 'b--', [1 numel(sa)], [310 310], 'r--'); hold off;
xlabel('object rank'); ylabel('Area (log scale)');
legend('Area', 'P = 195', 'P = 310', 'Location', 'northeast');
title('all 583 objects: bwareaopen(BW, P) keeps those on/above the line');

% ---------------------------------------------------------------------------
% bwareaopen: remove the small objects, then measure again.
Ps = [195 310];
kept = cell(1, 2);
for k = 1:2
    kept{k} = bwareaopen(BW, Ps(k));
    c = bwconncomp(kept{k}, 8);
    fprintf('\nbwareaopen(BW, %d): %d objects left, %d of %d white pixels kept', ...
        Ps(k), c.NumObjects, nnz(kept{k}), nnz(BW));
end
fprintf('\n');

gt = imread(fullfile(dataFolder, 'crack_label.png')) > 0;   % DeepCrack ground truth
near = imdilate(gt, strel('disk', 3, 0));
fprintf('\nshare of white pixels on (within 3 px of) the real crack:\n');
fprintf('  BW                    %3.0f%%\n', 100 * nnz(BW & near) / nnz(BW));
for k = 1:2
    fprintf('  bwareaopen(BW, %3d)   %3.0f%%\n', Ps(k), 100 * nnz(kept{k} & near) / nnz(kept{k}));
end

% Figure 4: before / after bwareaopen, with the remaining boxes and centroids.
fig = figure('Name', 'bwareaopen and the remaining objects');
subplot(2, 2, 1), imshow(BW), title(sprintf('BW: %d objects', bwconn.NumObjects));
for k = 1:2
    c = bwconncomp(kept{k}, 8);
    r = regionprops(c, 'BoundingBox', 'Centroid', 'Area');
    subplot(2, 2, 1 + k), imshow(kept{k}); hold on;
    for i = 1:numel(r)
        rectangle('EdgeColor', 'r', 'Position', r(i).BoundingBox, 'LineWidth', 1.5);
        plot(r(i).Centroid(1), r(i).Centroid(2), 'g+', 'MarkerSize', 10, 'LineWidth', 2);
    end
    hold off;
    title({sprintf('bwareaopen(BW, %d): %d objects', Ps(k), c.NumObjects), ...
           ['areas ' mat2str(sort([r.Area], 'descend'))]});
end
L = labelmatrix(bwconncomp(kept{1}, 8));
subplot(2, 2, 4), imshow(label2rgb(L, 'jet', 'k'));
title({'labelmatrix: one colour per object', '(after bwareaopen 195)'});

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
