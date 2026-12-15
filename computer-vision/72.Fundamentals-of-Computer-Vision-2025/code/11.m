clc;
clear;
close all;

% Types of padding (course: conv2 shapes + padarray).
%
% When the kernel sits on a border pixel, part of it hangs outside the image.
% Padding invents those missing pixels. padarray(A, [r c], padval, direction):
%   0 (default)   fill with zeros                      0 0 | 1 2 3 4 | 0 0
%   'replicate'   repeat the edge value                1 1 | 1 2 3 4 | 4 4
%   'symmetric'   mirror the image at its edge         2 1 | 1 2 3 4 | 4 3
%   'circular'    wrap around: the image repeats       3 4 | 1 2 3 4 | 1 2
% [r c] = how many rows / columns to add; direction 'both' (default) adds
% them on both sides, 'pre' only before (top/left), 'post' only after
% (bottom/right).
%
% conv2's shape option decides how much of the result is kept (conv2 itself
% always pads with zeros):
%   'full'  N + k - 1   bigger than the image
%   'same'  N           same size as the image
%   'valid' N - k + 1   only where the kernel fits inside -> no padding used

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'cameraman.tif');

I = imread(imagePath); % 256 x 256 uint8

% ---------------------------------------------------------------------------
% 1) conv2 shapes with a 3 x 3 kernel of ones (course).
w = ones(3, 3);
J = conv2(I, w, 'full');
k = conv2(I, w, 'same');
L = conv2(I, w, 'valid');

fprintf('I is %d x %d %s, kernel w = ones(3,3)\n', size(I), class(I));
fprintf('  J = conv2(I, w, ''full'')  -> %d x %d  (256 + 3 - 1, bigger)\n', size(J));
fprintf('  k = conv2(I, w, ''same'')  -> %d x %d  (same as I)\n', size(k));
fprintf('  L = conv2(I, w, ''valid'') -> %d x %d  (256 - 3 + 1, smaller)\n', size(L));
fprintf('  all three are %s: conv2 returns double, not uint8\n', class(J));
fprintf(['  w is NOT normalised: its weights add up to %d, so each output pixel is\n' ...
         '  the SUM of 9 pixels (max %d instead of 255); imshow needs [] to show it.\n\n'], ...
        sum(w(:)), max(J(:)));

% ---------------------------------------------------------------------------
% 2) padarray on a small vector (course), printed and drawn as grids.
A = [1 2 3 4];
pads = {padarray(A, [2 2]),                       'padarray(A, [2 2])  -> zeros, both sides',          2; ...
        padarray(A, [2 2], 'symmetric'),          'padarray(A, [2 2], ''symmetric'')  -> mirror',       2; ...
        padarray(A, [2 2], 'symmetric', 'post'),  'padarray(A, [2 2], ''symmetric'', ''post'')',        0; ...
        padarray(A, [2 2], 'replicate', 'post'),  'padarray(A, [2 2], ''replicate'', ''post'')',        0; ...
        padarray(A, [2 2], 'circular',  'post'),  'padarray(A, [2 2], ''circular'', ''post'')',         0};
fprintf('A = %s\n', mat2str(A));
for p = 1:size(pads, 1)
    fprintf('\n%s\n', pads{p, 2});
    disp(pads{p, 1});
end

% Figure 1: each padded array as a grid. The red box is the original A,
% everything outside it was added by padarray.
figure('Name', 'padarray on A = [1 2 3 4]');
for p = 1:size(pads, 1)
    P = pads{p, 1};
    pre = pads{p, 3};             % rows/cols added before A (2 for 'both', 0 for 'post')
    subplot(2, 3, p);
    imagesc(P, [0 4]); axis image; colormap(gray); set(gca, 'XTick', [], 'YTick', []);
    hold on;
    for r = 1:size(P, 1)
        for c = 1:size(P, 2)
            text(c, r, num2str(P(r, c)), 'HorizontalAlignment', 'center', ...
                'FontWeight', 'bold', 'Color', [1 1 1] * (P(r, c) < 2.5));
        end
    end
    rectangle('Position', [pre + 0.5, pre + 0.5, numel(A), 1], 'EdgeColor', 'r', 'LineWidth', 2.5);
    hold off;
    title(pads{p, 2});
end
subplot(2, 3, 6); axis off;
text(0, 0.5, {'red box = the original A', '', ...
              'zero:       fills with 0', ...
              'symmetric:  mirror image at the edge', ...
              'replicate:  copies the edge value', ...
              'circular:   continues from the other side', ...
              '', '''post'' pads only bottom / right'}, 'FontSize', 10);

% ---------------------------------------------------------------------------
% 3) The course on the image: circular padding, 2 pixels, bottom/right only.
I_pad = padarray(I, [2 2], 'circular', 'post');   % 258 x 258
I_pad_conv = conv2(I_pad, w, 'full');             % 260 x 260
fprintf('\nI_pad = padarray(I, [2 2], ''circular'', ''post'') -> %d x %d\n', size(I_pad));
fprintf('I_pad_conv = conv2(I_pad, w, ''full'')            -> %d x %d\n', size(I_pad_conv));
fprintf('circular: the 2 new bottom rows are a copy of the top 2 rows -> %d\n', ...
    isequal(I_pad(257:258, 1:256), I(1:2, :)));

% Figure 2: the original, the padded image (with a zoom on the bottom-right
% corner where the 2 new rows/columns are) and the 3 x 3 result.
figure('Name', 'Circular padding, 2 pixels, post');
subplot(2, 2, 1), imshow(I), title('I  (256 x 256)');
subplot(2, 2, 2), imshow(I_pad);
hold on; rectangle('Position', [0.5 0.5 256 256], 'EdgeColor', 'r'); hold off;
title({'I\_pad  (258 x 258)', 'red = original, outside = padding'});
subplot(2, 2, 3);
zoomRows = 241:258; zoomCols = 241:258;
imshow(I_pad(zoomRows, zoomCols), 'XData', [241 258], 'YData', [241 258]);
hold on; rectangle('Position', [240.5 240.5 16 16], 'EdgeColor', 'r', 'LineWidth', 2); hold off;
axis on; set(gca, 'XTick', [241 256 258], 'YTick', [241 256 258]);
title({'zoom: bottom-right corner', 'rows/cols 257-258 = copy of the top/left'});
subplot(2, 2, 4), imshow(I_pad_conv, []);
title({'conv2(I\_pad, ones(3), ''full'')', '260 x 260, shown with []'});

% ---------------------------------------------------------------------------
% 4) The course with a normalised 11 x 11 box (weights add up to 1).
w = ones(11, 11);
w = w / sum(w(:));            % every weight = 1/121 = 0.0083
fprintf('\nw = ones(11,11) / %d: every weight = %.4f, sum = %g\n', 121, w(1), sum(w(:)));

I_pad_conv      = conv2(I_pad, w, 'full');        % circular, post
I_pad_conv_same = conv2(I_pad, w, 'same');

I_pad_sym = padarray(I, [2 2], 'symmetric', 'post');
I_pad_conv_valid = conv2(I_pad_sym, w, 'valid');
I_pad_conv_same2 = conv2(I_pad_sym, w, 'same');
I_pad_conv_full  = conv2(I_pad_sym, w, 'full');

fprintf('circular post  -> full %d x %d, same %d x %d\n', size(I_pad_conv), size(I_pad_conv_same));
fprintf('symmetric post -> valid %d x %d, same %d x %d, full %d x %d\n', ...
    size(I_pad_conv_valid), size(I_pad_conv_same2), size(I_pad_conv_full));

% Figure 3: the course results. The 2-pixel padding is far less than the
% 5 pixels an 11 x 11 kernel needs on each side, and it is only on the
% bottom/right, so 'full' and 'same' still use conv2's zero padding -> dark
% edges, mostly on the top and left. 'valid' only keeps pixels where the
% kernel fits completely, so it has no dark edges but is smaller.
figure('Name', '11 x 11 box filter on post-padded images');
res = {I_pad_conv, 'circular post, ''full''', 'dark frame (zeros)'; ...
       I_pad_conv_same, 'circular post, ''same''', 'dark top/left edge'; ...
       I_pad_conv_valid, 'symmetric post, ''valid''', 'smaller, no dark edge'; ...
       I_pad_conv_same2, 'symmetric post, ''same''', 'dark top/left edge'; ...
       I_pad_conv_full, 'symmetric post, ''full''', 'dark frame (zeros)'};
for p = 1:5
    subplot(2, 3, p);
    imshow(res{p, 1}, [0 255]);
    title({sprintf('%s  %d x %d', res{p, 2}, size(res{p, 1})), res{p, 3}});
end
subplot(2, 3, 6); axis off;
text(0, 0.5, {'11 x 11 kernel needs 5 pixels', 'on EVERY side.', '', ...
              'padarray added only 2,', 'and only bottom / right,', ...
              'so conv2 fills the rest', 'with zeros -> dark edges.'}, 'FontSize', 10);

% ---------------------------------------------------------------------------
% 5) Doing it properly: pad 5 pixels on all sides with each type, then
% 'valid' (no extra zeros) -> 256 x 256 results that differ only at the border.
types = {0, 'replicate', 'symmetric', 'circular'};
names = {'zero', 'replicate', 'symmetric (mirror)', 'circular'};
fprintf('\n11 x 11 box, padarray 5 on all sides + ''valid'': mean of the top 5 rows\n');
fprintf('  original image top 5 rows: %.1f\n', mean(mean(double(I(1:5, :)))));
fig = figure('Name', 'Padding type changes only the border');
for p = 1:4
    out = conv2(padarray(I, [5 5], types{p}, 'both'), w, 'valid');
    fprintf('  %-19s %d x %d, top 5 rows: %.1f\n', names{p}, size(out), mean(mean(out(1:5, :))));
    subplot(2, 4, p);
    imshow(out, [0 255]);
    title(sprintf('%s  (%d x %d)', names{p}, size(out)));
    subplot(2, 4, p + 4);
    imshow(out(1:60, 1:60), [0 255]);   % zoom on the top-left corner
    title('zoom: top-left 60 x 60');
end
% circular wraps the bottom (dark grass) into the top (bright sky), so its
% top edge gets darker; zero padding darkens every edge.

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
