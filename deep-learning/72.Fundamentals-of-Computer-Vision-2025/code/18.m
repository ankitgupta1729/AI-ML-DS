clc;
clear;
close all;

% Color thresholding using the L*a*b* color space (course colors_thresh.m, part 2).
%
% rgb2lab turns R, G, B into three different numbers:
%   L  lightness            0 (black) .. 100 (white)
%   a  green  <-> red       negative = green,  positive = red/magenta
%   b  blue   <-> yellow    negative = blue,   positive = yellow
% L holds the brightness; a and b hold ONLY the colour. A dark red and a
% light red have different L but a similar (large positive) a. So "is it
% red?" becomes ONE test on ONE channel:   red_mask_lab = a_channel > 43
% In RGB the same question needed two channels (R - G > 0.5, see 17.m), and
% the answer still changes with brightness.
%
% How to pick the number: histogram(a_channel). The mandrill has a big peak
% around a = -8 (grey/green/yellow fur; the blue cheeks have a about -6 too) and a
% small separate peak around a = 60 (the red nose). Any threshold in the gap
% between them works; the course tries 37, 40 and settles on 43.

pkg load image

% Resolve the image path from this script so it works from any VS Code cwd.
scriptFolder = fileparts(mfilename('fullpath'));
imagePath = fullfile(scriptFolder, '..', 'data', 'mandrill.png');

% ---------------------------------------------------------------------------
% The course code.
I = im2double(imread(imagePath));
R_channel = I(:,:,1);
G_channel = I(:,:,2);
mask = R_channel - G_channel > 0.5;        % the RGB mask from 17.m

I_lab = rgb2lab(I);
L_channel = I_lab(:,:,1);
a_channel = I_lab(:,:,2);
B_channel = I_lab(:,:,3);                  % (the course calls the b channel B_channel)
red_mask_lab = a_channel > 43;

fprintf('I_lab = rgb2lab(I): %d x %d x %d %s\n', size(I_lab), class(I_lab));
fprintf('  L : %6.1f .. %5.1f   (lightness, 0..100)\n', min(L_channel(:)), max(L_channel(:)));
fprintf('  a : %6.1f .. %5.1f   (- green ... + red)\n', min(a_channel(:)), max(a_channel(:)));
fprintf('  b : %6.1f .. %5.1f   (- blue  ... + yellow)\n\n', min(B_channel(:)), max(B_channel(:)));

% Figure 1: the course's histogram(a_channel) (Octave: hist).
[cnt, ctr] = hist(a_channel(:), 100);
figure('Name', 'histogram(a_channel)');
bar(ctr, cnt, 1, 'FaceColor', [0 0.45 0.74], 'EdgeColor', 'none'); hold on;
yl = [0 max(cnt) * 1.05];
plot([37 37], yl, 'k:', [40 40], yl, 'k--', [43 43], yl, 'r', 'LineWidth', 2); hold off;
ylim(yl); xlim([-50 75]); grid on;
xlabel('a  (negative = green, positive = red)'); ylabel('number of pixels');
legend('a values', 'a = 37', 'a = 40', 'a = 43 (course)', 'Location', 'northeast');
title({'big peak around -8 = everything that is not red;  small peak near 60 = the red nose', ...
       'a threshold in the valley between the peaks separates them'});

% Figure 2: the course montage, exactly as MATLAB shows it, and why it looks odd.
% montage does NOT rescale doubles: 0..1 is black..white and everything above 1
% is white. L is 0..92, so it is completely white; a and b show white only
% where they are above 1, so they look like masks instead of grey images.
fprintf('course montage (no rescaling): white where the value > 1:\n');
fprintf('  L %.0f%%,  a %.0f%%,  b %.0f%%  -> L is a white square\n\n', ...
    100 * mean(L_channel(:) > 1), 100 * mean(a_channel(:) > 1), 100 * mean(B_channel(:) > 1));
g3 = @(X) repmat(min(max(double(X), 0), 1), [1 1 3]);   % what montage shows
figure('Name', 'Course: montage({I, L, a, b, red_mask_lab})');
montage(cat(4, I, g3(L_channel), g3(a_channel), g3(B_channel), g3(red_mask_lab)), 'Size', [2 3]);
title({'I | L (all > 1 -> white) | a (white where a > 1)', ...
       'b (white where b > 1) | red\_mask\_lab = a > 43'});

% Figure 3: the same channels rescaled, so you can see what they hold.
figure('Name', 'L, a, b rescaled');
subplot(1, 4, 1), imshow(I), title('I');
subplot(1, 4, 2), imshow(L_channel, [0 100]);
title({'L (0..100): lightness', 'like a grey version of I'});
subplot(1, 4, 3), imshow(a_channel, [-60 60]);
title({'a: dark = green, bright = red', 'nose very bright'});
subplot(1, 4, 4), imshow(B_channel, [-60 60]);
title({'b: dark = blue, bright = yellow', 'cheeks dark, fur bright'});

% ---------------------------------------------------------------------------
% Region colours in Lab (same patches as 17.m).
patches = {'red nose',    360:400, 210:270; ...
           'blue cheek',  200:280, 140:180; ...
           'orange eye',   50:65,  320:345; ...
           'yellow fur',  300:360,   5:40};
yn = {'no', 'YES'};
fprintf('region           L      a      b    a > 43?\n');
for p = 1:size(patches, 1)
    rr = patches{p, 2}; cc = patches{p, 3};
    c = squeeze(mean(mean(I_lab(rr, cc, :), 1), 2))';
    fprintf('%-12s  %5.1f  %5.1f  %5.1f   %s\n', patches{p, 1}, c, yn{1 + (c(2) > 43)});
end

% The three thresholds the course tried, and an automatic one (Otsu on a).
fprintf('\nthreshold    pixels in mask\n');
for t = [37 40 43]
    fprintf('  a > %2d     %5.2f%%\n', t, 100 * mean(a_channel(:) > t));
end
aN = mat2gray(a_channel);                          % a scaled to 0..1 for graythresh
tOtsu = min(a_channel(:)) + graythresh(aN) * (max(a_channel(:)) - min(a_channel(:)));
fprintf('  Otsu picks a > %.1f (%.2f%%): lower, but still between the two peaks (lowest point of the valley is about 34)\n', tOtsu, 100 * mean(a_channel(:) > tOtsu));

% ---------------------------------------------------------------------------
% Figure 4: the course's imshowpair(mask, red_mask_lab, 'montage') and where
% the two masks differ.
both    = mask & red_mask_lab;
onlyLab = red_mask_lab & ~mask;
onlyRGB = mask & ~red_mask_lab;
fprintf('\nRGB mask (R - G > 0.5): %d pixels,  Lab mask (a > 43): %d pixels\n', nnz(mask), nnz(red_mask_lab));
fprintf('  in both: %d,  only Lab: %d,  only RGB: %d\n', nnz(both), nnz(onlyLab), nnz(onlyRGB));

% Where are the "only Lab" pixels? Slightly pinker reds around the nose:
% R - G just under 0.5 (so the RGB test misses them), but a is still above
% 43, because a measures "how red" as one number instead of R minus G.
B_rgb = I(:,:,3);
groups = {both, 'in both    '; onlyLab, 'only in Lab'};
for p = 1:2
    s = groups{p, 1};
    fprintf('  mean of pixels %s: R %.2f  G %.2f  B %.2f   R-G %.2f   a %.1f\n', groups{p, 2}, ...
        mean(R_channel(s)), mean(G_channel(s)), mean(B_rgb(s)), ...
        mean(R_channel(s) - G_channel(s)), mean(a_channel(s)));
end

cmp = zeros([size(mask) 3]);
cmp(:,:,1) = both | onlyRGB;              % white = both, green = only Lab,
cmp(:,:,2) = both | onlyLab;              % magenta = only RGB
cmp(:,:,3) = both | onlyRGB;

figure('Name', 'imshowpair(mask, red_mask_lab, "montage")');
imshowpair(mask, red_mask_lab, 'montage');
title('RGB:  R - G > 0.5   (left)        Lab:  a > 43   (right)');

fig = figure('Name', 'Where the RGB and Lab masks differ');
subplot(1, 2, 1), imshow(cmp);
title({'white = both,  green = only Lab,  magenta = only RGB', ...
       'Lab also catches the pinker red where R - G is just under 0.5'});
subplot(1, 2, 2);
gray3 = repmat(rgb2gray(I), [1 1 3]);
m3 = repmat(red_mask_lab, [1 1 3]);
onlyRed = gray3; onlyRed(m3) = I(m3);
imshow(onlyRed);
title({'colour kept only where a > 43', '(the rest made grey)'});

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
