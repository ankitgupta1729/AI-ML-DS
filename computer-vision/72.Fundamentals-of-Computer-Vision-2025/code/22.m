clc;
clear;
close all;

% Morphological operations: erosion, dilation, opening, closing
% (course morphology_basics.m), then the crack segmentation that uses them
% (course imbinarize_.m).
%
% Morphology works on BINARY images with a small shape, the STRUCTURING
% ELEMENT (SE), e.g. SE = strel('disk', 5): a filled disk of radius 5.
%   imerode(BW, SE)   a pixel stays white only if the WHOLE SE, centred on it,
%                     fits inside the white region -> white shrinks,
%                     specks smaller than the SE vanish, holes grow.
%   imdilate(BW, SE)  a pixel becomes white if the SE touches ANY white pixel
%                     -> white grows, small holes and gaps get filled.
%   imopen  = erode, then dilate: removes white specks smaller than the SE,
%             the big shapes come back to (almost) their size, corners round.
%   imclose = dilate, then erode: fills dark holes/gaps smaller than the SE,
%             the big shapes keep their size.
%
% Notes on the course code:
%   * Octave needs strel('disk', 5, 0) (an exact disk); MATLAB's default
%     strel('disk', 5) uses N = 4, a fast approximation of the same disk.
%   * im2bw is old; imbinarize is the current name (both work here).
%   * Do not call variables open / close: close is the function used in
%     "close all", so the next run of the script fails. Here: I_open, I_close.
%   * hold on is not needed before imshow.

pkg load image

% Resolve the image paths from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
dataFolder = fullfile(scriptFolder, '..', 'data');

% ===========================================================================
% PART 1: the synthetic image (course morphology_basics.m)
% ===========================================================================
img = zeros(100, 100);
img(30:70, 30:70) = 1;          % large bright square (41 x 41)
img(48:52, 48:52) = 0;          % small dark hole inside it (5 x 5)
img(20:25, 20:25) = 1;          % small bright spot (6 x 6) -> removed by opening
before = img;
img(30:35, 71:73) = 0;          % "small dark gap next to the square"
fprintf('the "gap" line img(30:35, 71:73) = 0 changes %d pixels:\n', nnz(before ~= img));
fprintf('  columns 71:73 are just OUTSIDE the square (30:70), they are already 0.\n');
fprintf('  A gap INSIDE the edge, e.g. img(30:35, 68:70) = 0, would be a real notch.\n\n');

binary = im2bw(img);            % MATLAB today: imbinarize(img)
SE = strel('disk', 5, 0);       % MATLAB: strel('disk', 5)

erode    = imerode(binary, SE);
dilation = imdilate(binary, SE);
I_open   = imopen(binary, SE);
I_close  = imclose(binary, SE);

nh = getnhood(SE);              % the 0/1 shape of the SE
fprintf('SE = disk of radius 5: %d x %d, %d pixels\n', size(nh), nnz(nh));
names = {'binary', 'erode', 'dilation', 'imopen', 'imclose'};
res   = {binary, erode, dilation, I_open, I_close};
spot = false(100); spot(20:25, 20:25) = true;
hole = false(100); hole(48:52, 48:52) = true;
fprintf('%-9s  white px   spot (6x6) left   hole (5x5) still dark\n', 'image');
for p = 1:5
    R = res{p};
    fprintf('%-9s  %6d     %4d px            %3d px\n', names{p}, nnz(R), nnz(R & spot), nnz(~R & hole));
end

% Figure 1: the course's four results, labelled.
titles = {{'binary (original)', 'square + spot + hole'}, ...
          {'imerode', 'square shrinks, spot GONE, hole grows'}, ...
          {'imdilate', 'square grows, hole FILLED, spot grows'}, ...
          {'imopen = erode, dilate', 'spot removed, hole kept'}, ...
          {'imclose = dilate, erode', 'hole filled, spot kept'}};
figure('Name', 'Erosion, dilation, opening, closing (disk radius 5)');
for p = 1:5
    subplot(2, 3, p), imshow(res{p});
    hold on; rectangle('Position', [29.5 29.5 41 41], 'EdgeColor', 'r', 'LineStyle', '--'); hold off;
    title(titles{p});
end
subplot(2, 3, 6), imshow(nh);
title({'SE = strel(''disk'', 5)', sprintf('%d x %d', size(nh)), '(red dashes = original square)'});

% Figure 2: one row through the hole (row 50) and one through the spot (row 22).
% 1 = white, 0 = black.
figure('Name', 'Rows through the hole and the spot');
rowsToShow = [50 22];
rowText = {'row 50: square (30..70) with the hole (48..52)', 'row 22: the small spot (20..25)'};
cols = {'k', 'r', 'b', [0 0.6 0], [0.8 0.4 0]};
for k = 1:2
    subplot(2, 1, k); hold on;
    for p = 1:5
        stairs((1:100) - 0.5, double(res{p}(rowsToShow(k), :)) + 0.06 * (p - 1), ...
            'Color', cols{p}, 'LineWidth', 1.5);
    end
    hold off; ylim([-0.1 1.4]); xlim([0 100]); grid on;
    legend(names, 'Location', 'eastoutside');
    title(rowText{k}); xlabel('column'); ylabel('0 / 1 (lines offset a little)');
end

% ===========================================================================
% PART 2: crack segmentation (course imbinarize_.m) - DeepCrack 11134-2
% ===========================================================================
img = rgb2gray(imread(fullfile(dataFolder, 'crack.jpg')));   % MATLAB: im2gray
BW = imbinarize(img);                                        % one Otsu threshold

% multithresh(img, 3) is not in Octave: the same 3-threshold Otsu search,
% written out. It tries every t1 < t2 < t3 and keeps the one that makes the
% 4 classes most different (largest between-class variance).
if exist('multithresh', 'file')
    multi_T = multithresh(img, 3);
else
    p = accumarray(double(img(:)) + 1, 1, [256 1]) / numel(img);
    P = cumsum(p); M = cumsum(p .* (0:255)'); mT = M(end);
    best = -1; multi_T = [0 0 0];
    for a = 1:253
        for b = a + 1:254
            c = (b + 1:255)';
            s = M(a)^2 / max(P(a), eps) + (M(b) - M(a))^2 / max(P(b) - P(a), eps) ...
                + (M(c) - M(b)).^2 ./ max(P(c) - P(b), eps) + (mT - M(c)).^2 ./ max(1 - P(c), eps);
            [v, k] = max(s);
            if v > best, best = v; multi_T = [a b c(k)] - 1; end
        end
    end
end
label  = imquantize(img, multi_T);      % 1 = darkest class ... 4 = brightest
labelc = label2rgb(label);
label1 = label == 1;
label2 = label == 2;
label3 = label == 3;
fprintf('\nmultithresh(img, 3) = %s -> 4 classes, pixels per class: %s\n', ...
    mat2str(multi_T), mat2str(histc(label(:), 1:4)'));

% Course cleanup: wiener2 smooths label1 (0/1) into values 0..1; ~filtered is
% true only where the smoothed value is exactly 0 (far from any crack pixel),
% so the dark crack band gets WIDER; imfill(..., 'holes') then fills dark
% pieces that do not touch the image border (isolated specks).
filtered = wiener2(double(label1), [5 5]);   % double: wiener2 wants numbers
fill = imfill(~filtered, 'holes');
crack_course = ~fill;

% imoverlay(label2, fill) is not in Octave: paint the fill pixels yellow.
im_over = repmat(double(label2), [1 1 3]);
f3 = cat(3, fill, fill, false(size(fill)));
im_over(repmat(fill, [1 1 3])) = 0;
im_over = im_over + double(f3);              % yellow = [1 1 0]

% A morphology-only cleanup with what PART 1 showed:
%   imclose with a small disk joins the broken bits of the crack,
%   bwareaopen removes blobs smaller than 150 pixels (the concrete specks).
crack_morph = bwareaopen(imclose(label1, strel('disk', 1, 0)), 150);

% Score with DeepCrack's hand-drawn ground truth (see 20.m).
gt   = imread(fullfile(dataFolder, 'crack_label.png')) > 0;
near = imdilate(gt, strel('disk', 3, 0));
cand = {~BW, 'imbinarize: dark pixels'; label1, 'label1 (darkest class)'; ...
        crack_course, 'course: ~imfill(~wiener2)'; crack_morph, 'imclose + bwareaopen'};
fprintf('\nground truth crack: %.1f%% of the image\n', 100 * mean(gt(:)));
fprintf('%-28s  pixels   on crack   crack found\n', 'mask');
for p = 1:size(cand, 1)
    E = cand{p, 1};
    fprintf('%-28s  %5.2f%%    %4.0f%%       %4.0f%%\n', cand{p, 2}, 100 * mean(E(:)), ...
        100 * nnz(E & near) / max(nnz(E), 1), ...
        100 * nnz(imdilate(E, strel('disk', 3, 0)) & gt) / nnz(gt));
end
fprintf('(on crack = within 3 px of the real crack; found = real crack with a mask pixel within 3 px)\n');

% Figure 3: thresholding the crack image.
figure('Name', 'Crack: imbinarize and multithresh');
subplot(2, 3, 1), imshow(img), title('img (DeepCrack 11134-2)');
subplot(2, 3, 2), imshow(BW), title({'BW = imbinarize(img)', 'one threshold: crack = black'});
subplot(2, 3, 3), imshow(labelc);
title({sprintf('label2rgb(imquantize(img, %s))', mat2str(multi_T)), '4 classes, darkest = crack'});
subplot(2, 3, 4), imshow(label1), title({'label1 = label == 1', 'darkest: the crack (+ specks)'});
subplot(2, 3, 5), imshow(label2), title({'label2 = label == 2', 'dark grey: crack edges, stains'});
subplot(2, 3, 6), imshow(label3), title({'label3 = label == 3', 'mid grey concrete'});

% Figure 4: the course cleanup step by step.
figure('Name', 'Course cleanup: wiener2, ~, imfill, imoverlay');
subplot(2, 3, 1), imshow(label1), title('label1');
subplot(2, 3, 2), imshow(filtered), title({'filtered = wiener2(label1, [5 5])', 'looks the same, but has small', 'values (0..1) around the crack'});
subplot(2, 3, 3), imshow(~filtered), title({'~filtered', 'true only where filtered == 0'});
subplot(2, 3, 4), imshow(fill), title({'fill = imfill(~filtered, ''holes'')', 'specks inside the background filled'});
subplot(2, 3, 5), imshow(im_over), title({'imoverlay(label2, fill)', 'yellow = background, crack left dark'});
subplot(2, 3, 6), imshow(crack_course), title({'crack = ~fill', 'connected, but 2x too thick'});

% Figure 5: course result vs morphology cleanup vs ground truth.
fig = figure('Name', 'Crack masks vs the ground truth');
subplot(1, 3, 1), imshow(gt), title({'ground truth', sprintf('%.1f%% of the image', 100 * mean(gt(:)))});
subplot(1, 3, 2), imshow(crack_course);
title({'course: ~imfill(~wiener2(label1))', sprintf('%.1f%% of the image (too wide)', 100 * mean(crack_course(:)))});
subplot(1, 3, 3), imshow(crack_morph);
title({'bwareaopen(imclose(label1, disk 1), 150)', sprintf('%.1f%% of the image', 100 * mean(crack_morph(:)))});

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
