clc;
clear;
close all;

% Color thresholding using the RGB color space (course colors_thresh.m).
%
% An RGB image is three grey images stacked: I(:,:,1) red, I(:,:,2) green,
% I(:,:,3) blue. In each channel, bright = "a lot of that colour".
% Split them with imsplit (method 1) or I(:,:,k) (method 2):
%   [R, G, B] = imsplit(I);      or      R = I(:,:,1); G = I(:,:,2); B = I(:,:,3);
%
% Thresholding ONE channel is not enough to find a colour: R > 0.5 is true
% for red, but also for white, yellow, orange (they all contain a lot of red).
% What makes the mandrill's nose RED is "a lot of red AND little green", so
% the course thresholds the DIFFERENCE:
%   mask = R - G > 0.5      (true only where red is far above green)
%   red  nose : R high, G low   -> R - G big        -> in the mask
%   yellow fur: R high, G high  -> R - G small      -> not in the mask
%   blue cheek: R low,  G mid   -> R - G negative   -> not in the mask
%   white/grey: R = G           -> R - G about 0    -> not in the mask

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'mandrill.png');

% ---------------------------------------------------------------------------
% The course code.
I = imread(imagePath);
I = im2double(I);                         % 0..1, so the threshold 0.5 means "half"
% imsplit-method-1 (MATLAB only):  [R_channel, G_channel, B_channel] = imsplit(I);
% I(:,:,1)-method-2:
R_channel = I(:,:,1);
G_channel = I(:,:,2);
B_channel = I(:,:,3);

mask = R_channel - G_channel > 0.5;

fprintf('I: %d x %d x %d %s, values %.0f..%.0f\n', size(I), class(I), min(I(:)), max(I(:)));
fprintf('mask = R - G > 0.5: %s, %.1f%% of the pixels are true\n', class(mask), 100 * mean(mask(:)));

% Figure 1: the course montage {I, R, G, B, mask}.
% Octave's montage needs the images stacked along dimension 4 with the same
% number of colour planes, so the grey channels and the mask are repeated 3x.
g3 = @(X) repmat(double(X), [1 1 3]);
figure('Name', 'Course: montage({I, R, G, B, mask})');
montage(cat(4, I, g3(R_channel), g3(G_channel), g3(B_channel), g3(mask)), 'Size', [2 3]);
title({'I | R channel | G channel', 'B channel | mask = R - G > 0.5'});

% ---------------------------------------------------------------------------
% Figure 2: each channel labelled. Bright = a lot of that colour.
figure('Name', 'The three channels');
subplot(1, 4, 1), imshow(I), title('I (RGB)');
subplot(1, 4, 2), imshow(R_channel), title({'R = I(:,:,1)', 'nose bright (very red)'});
subplot(1, 4, 3), imshow(G_channel), title({'G = I(:,:,2)', 'nose dark (no green)'});
subplot(1, 4, 4), imshow(B_channel), title({'B = I(:,:,3)', 'cheeks bright (blue)'});

% ---------------------------------------------------------------------------
% The colour of a few regions, as numbers (mean of a small patch).
patches = {'red nose',    360:400, 210:270; ...
           'blue cheek',  200:280, 140:180; ...
           'orange eye',   50:65,  320:345; ...
           'yellow fur',  300:360,   5:40};
yn = {'no', 'YES'};
fprintf('\nregion          R      G      B     R-G   in mask?\n');
for p = 1:size(patches, 1)
    rr = patches{p, 2}; cc = patches{p, 3};
    c = squeeze(mean(mean(I(rr, cc, :), 1), 2))';
    fprintf('%-12s  %5.2f  %5.2f  %5.2f  %6.2f   %s\n', patches{p, 1}, c, c(1) - c(2), ...
        yn{1 + (c(1) - c(2) > 0.5)});
end

% ---------------------------------------------------------------------------
% Figure 3: the course's improfile. MATLAB's improfile lets you draw a line
% on the image and plots R, G, B along it. Octave has no improfile, so the
% line is fixed here (left cheek -> nose -> right cheek) and sampled the same
% way (nearest pixel at evenly spaced points).
x1 = 110; y1 = 170; x2 = 410; y2 = 300;  % (x = column, y = row)
n = round(hypot(x2 - x1, y2 - y1));
xs = round(linspace(x1, x2, n)); ys = round(linspace(y1, y2, n));
idx = sub2ind([size(I, 1) size(I, 2)], ys, xs);
pr = R_channel(idx); pg = G_channel(idx); pb = B_channel(idx);
d = 1:n;

figure('Name', 'improfile: R, G, B along a line');
subplot(1, 2, 1), imshow(I); hold on;
plot([x1 x2], [y1 y2], 'w-', 'LineWidth', 2); plot(x1, y1, 'wo', 'MarkerFaceColor', 'w');
hold off; title({'the line (starts at the white dot)', 'blue cheek -> red nose -> blue cheek'});
subplot(1, 2, 2);
plot(d, pr, 'r', d, pg, 'g', d, pb, 'b', 'LineWidth', 1.2); hold on;
plot(d, pr - pg, 'k', 'LineWidth', 2);
plot([1 n], [0.5 0.5], 'k--'); hold off;
xlim([1 n]); ylim([-0.6 1.05]); grid on;
xlabel('distance along the line (pixels)'); ylabel('value (0..1)');
legend('R', 'G', 'B', 'R - G', 'threshold 0.5', 'Location', 'southoutside', 'Orientation', 'horizontal');
title({'on the nose R is high and G low,', 'so R - G (black) rises above 0.5 only there'});

% ---------------------------------------------------------------------------
% Figure 4: why R - G and not just R.
D = R_channel - G_channel;
maskR = R_channel > 0.5;
fprintf('\nR > 0.5 alone      : %.1f%% of the pixels (nose + yellow fur + eyes + light hair)\n', 100 * mean(maskR(:)));
fprintf('R - G > 0.5        : %.1f%% (the red nose only)\n', 100 * mean(mask(:)));

figure('Name', 'Why threshold R - G instead of R');
subplot(2, 3, 1), imshow(maskR), title({'R > 0.5', 'nose AND yellow fur, eyes, hair'});
subplot(2, 3, 2), imshow(D, [-1 1]); colorbar;
title({'R - G  (grey = 0)', 'bright only where red beats green'});
subplot(2, 3, 3), imshow(mask), title({'R - G > 0.5', 'just the nose'});
subplot(2, 3, 4:6);
[cnt, ctr] = hist(D(:), -1:0.02:1);
bar(ctr, cnt, 1, 'FaceColor', [0.6 0.6 0.6], 'EdgeColor', 'none'); hold on;
plot([0.5 0.5], [0 max(cnt)], 'r', 'LineWidth', 2); hold off;
xlim([-1 1]); grid on;
xlabel('R - G'); ylabel('number of pixels');
title('histogram of R - G: the nose is the small group to the right of the red line (0.5)');

% ---------------------------------------------------------------------------
% Figure 5: using the mask. Keep only the masked pixels in colour (rest grey),
% and the same idea for the BLUE cheeks: B - R > 0.25.
gray3 = repmat(rgb2gray(I), [1 1 3]);
m3 = repmat(mask, [1 1 3]);
onlyRed = gray3; onlyRed(m3) = I(m3);
maskBlue = B_channel - R_channel > 0.25;
b3 = repmat(maskBlue, [1 1 3]);
onlyBlue = gray3; onlyBlue(b3) = I(b3);
fprintf('B - R > 0.25 (blue cheeks): %.1f%% of the pixels\n', 100 * mean(maskBlue(:)));

fig = figure('Name', 'Using the colour masks');
subplot(2, 2, 1), imshow(mask), title('mask = R - G > 0.5');
subplot(2, 2, 2), imshow(onlyRed), title({'colour kept only inside the mask', '(the rest made grey)'});
subplot(2, 2, 3), imshow(maskBlue), title('maskBlue = B - R > 0.25');
subplot(2, 2, 4), imshow(onlyBlue), title('same trick for the blue cheeks');

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
