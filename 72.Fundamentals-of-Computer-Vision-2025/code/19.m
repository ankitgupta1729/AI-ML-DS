clc;
clear;
close all;

% Color thresholding using the HSV color space (course colors_thresh.m, part 3).
%
% rgb2hsv turns R, G, B into (all three 0..1 for a double image):
%   H  hue         WHICH colour, as a position on the colour wheel:
%                  0 red -> 0.17 yellow -> 0.33 green -> 0.5 cyan
%                  -> 0.67 blue -> 0.83 magenta -> 1 red again
%   S  saturation  HOW MUCH colour: 0 = grey/white, 1 = pure colour
%   V  value       HOW BRIGHT: 0 = black, 1 = brightest
% So "red" is a test on all three: hue near red, saturated enough to be a
% colour (not grey), and bright enough not to be black.
%
% !! Hue is a CIRCLE: red sits at BOTH ends, h near 0 AND h near 1.
% The course line
%     hsv_mask_red = h_channel > 0.9 & s_channel < 0.9 & v_channel > 0.3;
% has two problems:
%   1. h > 0.9 only takes the reds just below 1 (pinkish/magenta reds) and
%      misses the reds just above 0 - on this mandrill that is most of the nose.
%   2. s < 0.9 keeps the LESS saturated pixels; to find a colour you want the
%      MORE saturated ones (s > something), otherwise greyish pixels get in.
% The corrected test wraps around the circle and asks for saturated pixels:
%     red = (h > 0.95 | h < 0.05) & s > 0.4 & v > 0.3;

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'mandrill.png');

% ---------------------------------------------------------------------------
% The course code.
I = im2double(imread(imagePath));

I_hsv = rgb2hsv(I);
h_channel = I_hsv(:,:,1);
s_channel = I_hsv(:,:,2);
v_channel = I_hsv(:,:,3);

hsv_mask_red = h_channel > 0.9 & s_channel < 0.9 & v_channel > 0.3;   % course version

fprintf('I_hsv = rgb2hsv(I): %d x %d x %d %s, every channel 0..1\n', size(I_hsv), class(I_hsv));
fprintf('  h %.2f..%.2f   s %.2f..%.2f   v %.2f..%.2f\n\n', min(h_channel(:)), max(h_channel(:)), ...
    min(s_channel(:)), max(s_channel(:)), min(v_channel(:)), max(v_channel(:)));

% Figure 1: the course montage {I_hsv, h, s, v} (plus the mask).
% I_hsv is shown as if H, S, V were R, G, B, so its colours mean nothing:
% it is just three numbers per pixel displayed in the wrong colour system.
g3 = @(X) repmat(double(X), [1 1 3]);
figure('Name', 'Course: montage({I_hsv, h, s, v, hsv_mask_red})');
montage(cat(4, I_hsv, g3(h_channel), g3(s_channel), g3(v_channel), g3(hsv_mask_red)), 'Size', [2 3]);
title({'I\_hsv shown as RGB (false colours) | h | s', ...
       'v | course mask: h > 0.9 & s < 0.9 & v > 0.3'});

% ---------------------------------------------------------------------------
% Figure 2: what the channels mean, with a hue colour bar.
figure('Name', 'H, S, V explained');
subplot(2, 4, 1), imshow(I), title('I');
subplot(2, 4, 2), imshow(h_channel); colormap(gca, hsv); colorbar;
title({'h shown with the hue colours', 'nose: red at BOTH ends of the bar'});
subplot(2, 4, 3), imshow(s_channel), title({'s: bright = strong colour', 'nose, cheeks, eyes bright'});
subplot(2, 4, 4), imshow(v_channel), title({'v: bright = bright pixel', 'dark only in shadows'});
subplot(2, 4, 5:8);
hueStrip = hsv2rgb(cat(3, repmat(linspace(0, 1, 360), 20, 1), ones(20, 360), ones(20, 360)));
imagesc([0 1], [0 1], hueStrip); set(gca, 'YTick', []); xlabel('hue h');
set(gca, 'XTick', 0:1/6:1, 'XTickLabel', {'0 red', '0.17 yellow', '0.33 green', '0.5 cyan', ...
    '0.67 blue', '0.83 magenta', '1 red'});
hold on;
patch([0.9 1 1 0.9], [0 0 1 1], 'w', 'FaceAlpha', 0, 'EdgeColor', 'k', 'LineWidth', 2, 'LineStyle', '--');
patch([0 0.05 0.05 0], [0 0 1 1], 'w', 'FaceAlpha', 0, 'EdgeColor', 'k', 'LineWidth', 2);
patch([0.95 1 1 0.95], [0 0 1 1], 'w', 'FaceAlpha', 0, 'EdgeColor', 'k', 'LineWidth', 2);
hold off;
title({'the hue circle cut open: red appears at both ends', ...
       'dashed = course (h > 0.9, one end only)   solid = corrected (h < 0.05 OR h > 0.95)'});

% ---------------------------------------------------------------------------
% The nose in numbers. Use the Lab mask from 18.m (a > 43) as the reference
% "this is the red nose", and look at its hue, saturation and value.
I_lab = rgb2lab(I);
nose = I_lab(:,:,2) > 43;
hn = h_channel(nose); sn = s_channel(nose); vn = v_channel(nose);
fprintf('the red nose (%d pixels, the Lab mask a > 43 from 18.m):\n', nnz(nose));
fprintf('  hue < 0.05      : %5.1f%%   <- the "red near 0" end\n', 100 * mean(hn < 0.05));
fprintf('  hue > 0.9       : %5.1f%%   <- the only part h > 0.9 can find\n', 100 * mean(hn > 0.9));
fprintf('  saturation      : median %.2f (%.1f%% have s >= 0.9 and are thrown out by s < 0.9)\n', ...
    median(sn), 100 * mean(sn >= 0.9));
fprintf('  value           : median %.2f\n\n', median(vn));

% Figure 3: the course's histograms of h, s, v, with the nose drawn on top.
figure('Name', 'histogram(h), histogram(s), histogram(v)');
chans = {h_channel, 'h (hue)'; s_channel, 's (saturation)'; v_channel, 'v (value)'};
for p = 1:3
    X = chans{p, 1};
    subplot(3, 1, p);
    [cAll, x] = hist(X(:), 0.005:0.01:0.995);
    cNose = hist(X(nose), x);
    bar(x, cAll, 1, 'FaceColor', [0.75 0.75 0.75], 'EdgeColor', 'none'); hold on;
    bar(x, cNose, 1, 'FaceColor', [0.85 0.1 0.1], 'EdgeColor', 'none'); hold off;
    xlim([0 1]); grid on; ylabel('pixels');
    title(chans{p, 2});
    if p == 1
        legend('whole image', 'red nose', 'Location', 'northeast');
        title({'h (hue): the nose is the red bars at BOTH ends (mostly near 0)', ''});
    end
end
xlabel('value 0..1');

% ---------------------------------------------------------------------------
% Course mask vs corrected mask.
red_fixed = (h_channel > 0.95 | h_channel < 0.05) & s_channel > 0.4 & v_channel > 0.3;
masks = {hsv_mask_red, 'course: h > 0.9 & s < 0.9 & v > 0.3'; ...
         red_fixed,    'fixed: (h > 0.95 | h < 0.05) & s > 0.4 & v > 0.3'};
fprintf('mask                                               pixels   nose found   outside the nose\n');
for p = 1:2
    M = masks{p, 1};
    fprintf('%-50s %6.2f%%   %6.1f%%      %6d\n', masks{p, 2}, 100 * mean(M(:)), ...
        100 * nnz(M & nose) / nnz(nose), nnz(M & ~nose));
end

% Figure 4: the two masks next to each other, and the colour they keep.
gray3 = repmat(rgb2gray(I), [1 1 3]);
fig = figure('Name', 'HSV red mask: course vs corrected');
for p = 1:2
    M = masks{p, 1};
    m3 = repmat(M, [1 1 3]);
    keep = gray3; keep(m3) = I(m3);
    subplot(2, 2, p), imshow(M);
    title({masks{p, 2}, sprintf('finds %.0f%% of the nose', 100 * nnz(M & nose) / nnz(nose))});
    subplot(2, 2, p + 2), imshow(keep);
    title('colour kept only inside the mask');
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
