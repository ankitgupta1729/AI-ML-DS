clc;
clear;
close all;

% Range and entropy filters (course nonfilters.m, slides "Range Filter",
% "Entropy filter" and the stdfilt / rangefilt / entropyfilt table).
%
% Like stdfilt, both look at the neighbourhood of every pixel and put ONE
% number describing that neighbourhood in the output:
%   rangefilt(I)            max - min of the 3 x 3 window
%                           "how big is the jump?"  -> edges, high contrast
%   entropyfilt(I, nhood)   -sum(p .* log2(p)), p = histogram of the window
%                           "how many DIFFERENT grey levels, how evenly mixed?"
%                           -> texture complexity / randomness
%                           0 bits = all pixels equal, max = log2(number of pixels)
% Entropy ignores HOW FAR apart the values are: nine values 10, 11, ..., 18
% (range 8) are maximum entropy, while eight 10s and one 200 (range 190) are
% almost zero entropy. That is why the three filters see different things.
%
% Defaults: rangefilt uses a 3 x 3 window, entropyfilt a 9 x 9 window.
% rangefilt returns the SAME class as the input (uint8 here), entropyfilt
% returns double (0 .. 8 bits for uint8), so show it with imshow(J, []).

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'dog.jpg');

% ---------------------------------------------------------------------------
% 1) The slide example: the same 5 x 5 image as the std slide.
A = uint8([ 17  24 250   8  15;
            23   5 237  14  16;
             4   6 244  20  22;
            10  12 253 251   3;
            11  18 240 239   9]);
w = double(A(2:4, 1:3));
R = rangefilt(A);                       % 3 x 3 window (default)
E = entropyfilt(A, true(3));            % 3 x 3 window, like the slide
E9 = entropyfilt(A);                    % default 9 x 9 window
fprintf('window around A(3,2) = 6: %s\n', mat2str(w(:)'));
fprintf('range   = max - min = %d - %d = %d   (rangefilt(A) at (3,2) = %d)\n', ...
    max(w(:)), min(w(:)), max(w(:)) - min(w(:)), R(3, 2));
fprintf('entropy = 9 different values, each p = 1/9 -> log2(9) = %.2f   (entropyfilt(A, true(3)) = %.2f)\n', ...
    log2(9), E(3, 2));
fprintf('entropyfilt(A) with the DEFAULT 9 x 9 window gives %.2f everywhere:\n', E9(3, 2));
fprintf('  the window covers the whole (mirror-padded) 5 x 5 image, not the 3 x 3 of the slide\n\n');

grids = {double(A), 'input A (blue = window around 6)', '%d', [0 255]; ...
         double(R), 'rangefilt(A): max - min', '%d', [0 255]; ...
         E, 'entropyfilt(A, true(3)) (bits)', '%.2f', [0 log2(9)]};
figure('Name', 'Slide examples: rangefilt and entropyfilt on a 5 x 5 image');
for p = 1:3
    G = grids{p, 1};
    subplot(1, 3, p);
    imagesc(G, grids{p, 4}); axis image; colormap(gray); set(gca, 'XTick', [], 'YTick', []);
    for i = 1:5
        for j = 1:5
            text(j, i, sprintf(grids{p, 3}, G(i, j)), 'HorizontalAlignment', 'center', ...
                'FontWeight', 'bold', 'Color', 'r');
        end
    end
    hold on;
    if p == 1
        rectangle('Position', [0.5 1.5 3 3], 'EdgeColor', 'b', 'LineWidth', 3);
    else
        rectangle('Position', [1.5 2.5 1 1], 'EdgeColor', 'b', 'LineWidth', 3);
    end
    hold off;
    title(grids{p, 2});
end

% ---------------------------------------------------------------------------
% 2) Range, std and entropy measure DIFFERENT things. Three 3 x 3 windows:
wins  = {uint8(100 * ones(3)), ...                        % flat
         uint8([10 10 10; 10 200 10; 10 10 10]), ...      % one big jump
         uint8([10 11 12; 13 14 15; 16 17 18])};          % 9 slightly different values
wname = {'flat (all 100)', 'one big jump (eight 10s, one 200)', 'gentle mix (10, 11, ..., 18)'};
fprintf('%-36s %7s %7s %9s\n', 'window', 'range', 'std', 'entropy');
figure('Name', 'Range vs std vs entropy on three windows');
for p = 1:3
    W = wins{p};
    rr = double(max(W(:)) - min(W(:)));
    ss = std(double(W(:)));
    ee = abs(entropy(W));                 % abs: a flat window gives -0
    fprintf('%-36s %7d %7.1f %9.2f\n', wname{p}, rr, ss, ee);
    subplot(1, 3, p);
    imagesc(W, [0 255]); axis image; colormap(gray); set(gca, 'XTick', [], 'YTick', []);
    for i = 1:3
        for j = 1:3
            text(j, i, num2str(W(i, j)), 'HorizontalAlignment', 'center', 'FontWeight', 'bold', 'Color', 'r');
        end
    end
    title({wname{p}, sprintf('range %d,  std %.1f,  entropy %.2f bits', rr, ss, ee)});
end
fprintf(['-> the big jump has the biggest range/std but LOW entropy (only 2 grey levels);\n' ...
         '   the gentle mix has a tiny range but the MAXIMUM entropy (9 different levels).\n\n']);

% ---------------------------------------------------------------------------
% 3) The course code on the dog image.
I = imread(imagePath);
I_gray = rgb2gray(I);                   % MATLAB: im2gray(I)
nHood = true(21);

I_stdfilt = stdfilt(I_gray, nHood);
I_range   = rangefilt(I_gray);
I_ent     = entropyfilt(I_gray, nHood); % (the course first typed I_entropy here -> error)
I_ent9    = entropyfilt(I_gray);        % default 9 x 9

fprintf('I_range: class %s, %d .. %d (uint8 like the input, imshow works directly)\n', ...
    class(I_range), min(I_range(:)), max(I_range(:)));
fprintf('I_ent  : class %s, %.2f .. %.2f bits (max possible log2(256) = 8)\n', ...
    class(I_ent), min(I_ent(:)), max(I_ent(:)));

% The course figures, one imshowpair each.
figure('Name', 'imshowpair(I_gray, I_range, "montage")');
imshowpair(I_gray, I_range, 'montage');
title('rangefilt(I\_gray), 3 x 3: thin bright lines only where the brightness jumps');
figure('Name', 'imshowpair(I_gray, I_ent, "montage")');
imshowpair(I_gray, I_ent, 'montage');
title('entropyfilt(I\_gray, true(21)): bright = many different grey levels nearby');

% The slide table as images: the three filters side by side.
figure('Name', 'stdfilt vs rangefilt vs entropyfilt');
subplot(1, 4, 1), imshow(I_gray), title({'I\_gray', ''});
subplot(1, 4, 2), imshow(I_stdfilt, []);
title({'stdfilt 21 x 21', 'rough vs smooth'});
subplot(1, 4, 3), imshow(I_range);
title({'rangefilt 3 x 3', 'edges, high contrast'});
subplot(1, 4, 4), imshow(I_ent9, []);
title({'entropyfilt 9 x 9', 'texture complexity'});

% Entropy notices tiny variations that range/std barely see: compare a
% patch of snow with a patch of tree branches.
snow = [650 700 50 150]; tree = [100 150 300 400];  % [rows cols] of each patch
rs = double(I_range(snow(1):snow(2), snow(3):snow(4)));
rt = double(I_range(tree(1):tree(2), tree(3):tree(4)));
es = I_ent9(snow(1):snow(2), snow(3):snow(4));
et = I_ent9(tree(1):tree(2), tree(3):tree(4));
fprintf('\nmean over a patch      range 3x3   entropy 9x9\n');
fprintf('  smooth snow          %8.1f   %8.2f bits\n', mean(rs(:)), mean(es(:)));
fprintf('  tree branches        %8.1f   %8.2f bits\n', mean(rt(:)), mean(et(:)));

% ---------------------------------------------------------------------------
% 4) Application from the course's Command Window: texture segmentation.
%    entropy map -> rescale to 0..1 -> smooth with a big median -> binarize.
J_ent = rescale(I_ent);
smoothing = medfilt2(J_ent, [21 21]);
bin = imbinarize(smoothing);            % Otsu threshold
fprintf('\ntexture segmentation: %.0f%% of the image is "complex texture" (white)\n', 100 * mean(bin(:)));

fig = figure('Name', 'Texture segmentation with entropyfilt');
subplot(1, 4, 1), imshow(I_gray), title({'I\_gray', ''});
subplot(1, 4, 2), imshow(J_ent), title({'J\_ent = rescale(entropy 21 x 21)', '0..1'});
subplot(1, 4, 3), imshow(smoothing), title({'medfilt2(J\_ent, [21 21])', 'blobs smoothed'});
subplot(1, 4, 4), imshow(bin), title({'imbinarize (Otsu)', 'white = textured, black = smooth'});

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
