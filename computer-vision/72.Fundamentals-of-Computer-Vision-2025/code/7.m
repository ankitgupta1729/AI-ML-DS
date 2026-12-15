clc;
clear;
close all;

% Linear filters: correlation vs convolution, and conv2's 'full' / 'same' /
% 'valid' shapes (course slides "Linear filters" + conv2 demo).
%
% Both operations slide a kernel w over the signal f and, at every position,
% multiply the overlapping values and add them up. The ONLY difference:
%   correlation  slides w as it is            (1 2 4 2 8)
%   convolution  slides w ROTATED by 180 deg  (8 2 4 2 1)
% conv2 is convolution, so YES: conv2 rotates the kernel by 180 degrees.
% That is why conv2 of a single 1 (an "impulse") gives back w in its original
% order, while correlation gives it back reversed.
%
% Padding: near the ends the kernel hangs off the signal; conv2 fills the
% missing values with 0 (zero padding). The shape option picks how much of the
% result to keep:
%   'full'  every position where w touches f at all   (full padding)
%   'same'  the part centred on f, same length as f    (zero padding)
%   'valid' only where w fits completely inside f      (no padding)

pkg load image

I = [0 0 0 1 0 0 0 0]; % the signal f: one 1 (an impulse) at position 4
w = [1 2 4 2 8];       % the kernel

N = numel(I);
M = numel(w);
w_rot = rot90(w, 2);   % w rotated by 180 degrees: [8 2 4 2 1]

% ---------------------------------------------------------------------------
% The course commands.
full_result  = conv2(I, w, 'full');
same_result  = conv2(I, w, 'same');
valid_result = conv2(I, w, 'valid');

% Correlation: the same sliding sum but with w NOT rotated. filter2 does
% correlation (imfilter's default is correlation too).
corr_full = filter2(w, I, 'full');

% ---------------------------------------------------------------------------
% Do the sliding by hand, exactly like the slide, to see which kernel conv2 uses.
% Full padding: add M-1 = 4 zeros on each side so every overlap is computed.
I_pad = [zeros(1, M - 1), I, zeros(1, M - 1)];
manual_conv = zeros(1, N + M - 1);
manual_corr = zeros(1, N + M - 1);

fprintf('f (zero padded) = %s\n', mat2str(I_pad));
fprintf('w               = %s\n', mat2str(w));
fprintf('w rotated 180   = %s   <- what convolution slides\n\n', mat2str(w_rot));

fprintf('Convolution by hand: slide w rotated (8 2 4 2 1) one step at a time\n');
fprintf('shift | values of f under the kernel | sum of f .* [8 2 4 2 1]\n');
for n = 1:(N + M - 1)
    window = I_pad(n:n + M - 1);          % the M values under the kernel
    manual_conv(n) = sum(window .* w_rot); % convolution: rotated kernel
    manual_corr(n) = sum(window .* w);     % correlation: kernel as it is
    fprintf('%5d | %s | %d\n', n, sprintf('%d ', window), manual_conv(n));
end

fprintf('\n                               result\n');
fprintf('by hand, w rotated 180 (conv) : %s\n', mat2str(manual_conv));
fprintf('by hand, w as it is   (corr)  : %s\n', mat2str(manual_corr));
fprintf('conv2(I, w, ''full'')           : %s\n', mat2str(full_result));
fprintf('filter2(w, I, ''full'') (corr)  : %s\n\n', mat2str(corr_full));

if isequal(manual_conv, full_result)
    fprintf('conv2 matches the sliding with the ROTATED kernel -> conv2 rotates w by 180 degrees.\n');
end
if ~isequal(manual_corr, full_result)
    fprintf('conv2 does NOT match the sliding with the unrotated kernel (that is correlation).\n\n');
end

fprintf('conv2(I, w, ''full'')  = %s   (%d values = N + M - 1)\n', mat2str(full_result), numel(full_result));
fprintf('conv2(I, w, ''same'')  = %s   (%d values = N, the centre of full)\n', mat2str(same_result), numel(same_result));
fprintf('conv2(I, w, ''valid'') = %s   (%d values = N - M + 1, no padding)\n\n', mat2str(valid_result), numel(valid_result));

% The other padding types from the slide, shown on a short signal.
% (conv2 itself only does zero padding; padarray makes the other kinds.)
s = [1 2 3];
fprintf('Padding types, 2 values added on each side of %s:\n', mat2str(s));
fprintf('  zero      : %s\n', mat2str(padarray(s, [0 2], 0)));
fprintf('  replicate : %s   (repeat the edge value)\n', mat2str(padarray(s, [0 2], 'replicate')));
fprintf('  mirror    : %s   (reflect the signal at its edges)\n\n', mat2str(padarray(s, [0 2], 'symmetric')));

% An average (mean) filter is symmetric, so rotating it changes nothing:
% for it, convolution and correlation give the same result.
avg = ones(1, 3) / 3;
fprintf('Average kernel %s rotated 180 = %s -> same kernel, so conv = corr for it.\n', ...
    mat2str(avg, 3), mat2str(rot90(avg, 2), 3));

% ---------------------------------------------------------------------------
% Figure 1: correlation vs convolution, side by side (the slide, as plots).
% Position of each full-result value on f's axis. Shifting by floor(M/2) puts
% the kernel's CENTRE on each position, so the 'same' part lines up with f 1..8.
x_full = (1:N + M - 1) - floor(M / 2);
fig1 = figure('Name', 'Correlation vs convolution (1-D)');

subplot(3, 2, 1);
stem(1:N, I, 'filled', 'k'); title('f = [0 0 0 1 0 0 0 0]  (impulse at 4)');
xlim([x_full(1) - 0.5, x_full(end) + 0.5]); ylim([0 1.5]);

subplot(3, 2, 2);
stem(1:M, w, 'filled', 'b'); title('kernel w = [1 2 4 2 8]');
xlim([0.5 M + 0.5]); ylim([0 10]);
text(1:M, w + 0.8, num2str(w'), 'HorizontalAlignment', 'center');

subplot(3, 2, 3);
stem(1:M, w, 'filled', 'b'); title('Correlation slides w AS IT IS: 1 2 4 2 8');
xlim([0.5 M + 0.5]); ylim([0 10]);
text(1:M, w + 0.8, num2str(w'), 'HorizontalAlignment', 'center');

subplot(3, 2, 4);
stem(1:M, w_rot, 'filled', 'r'); title('Convolution slides w ROTATED 180: 8 2 4 2 1');
xlim([0.5 M + 0.5]); ylim([0 10]);
text(1:M, w_rot + 0.8, num2str(w_rot'), 'HorizontalAlignment', 'center');

subplot(3, 2, 5);
stem(x_full, corr_full, 'filled', 'b');
title('Correlation result: w comes out REVERSED');
xlabel('position'); xlim([x_full(1) - 0.5, x_full(end) + 0.5]); ylim([0 10]);
nz = corr_full > 0;
text(x_full(nz), corr_full(nz) + 0.8, num2str(corr_full(nz)'), 'HorizontalAlignment', 'center');

subplot(3, 2, 6);
stem(x_full, full_result, 'filled', 'r');
title('conv2 result: w comes out in ORIGINAL order, centred on the 1');
xlabel('position'); xlim([x_full(1) - 0.5, x_full(end) + 0.5]); ylim([0 10]);
nz = full_result > 0;
text(x_full(nz), full_result(nz) + 0.8, num2str(full_result(nz)'), 'HorizontalAlignment', 'center');

% ---------------------------------------------------------------------------
% Figure 2: which part of the full result 'full', 'same' and 'valid' keep.
% The grey stems are the whole full result; the coloured ones are kept.
same_start  = floor(M / 2) + 1;            % 'same' = centre N values of full
valid_start = M;                           % 'valid' = where w is fully inside f
shapes = {'full',  1:N + M - 1, 'all 12 values (N+M-1): full padding, output longer than f'; ...
          'same',  same_start:same_start + N - 1, '8 values (N): zero padding, same length as f'; ...
          'valid', valid_start:valid_start + N - M, '4 values (N-M+1): no padding, w fully inside f'};
shapeColour = {'r', [0 0.6 0], [0.5 0 0.8]};

fig2 = figure('Name', 'conv2 shapes: full, same, valid');
for k = 1:3
    keep = shapes{k, 2};
    subplot(3, 1, k);
    hold on;
    % Shade the positions of the original signal f (1..8).
    patch([0.5 N + 0.5 N + 0.5 0.5], [0 0 9.5 9.5], [0.92 0.92 0.92], 'EdgeColor', 'none');
    h = stem(x_full, full_result);
    set(h, 'Color', [0.7 0.7 0.7], 'MarkerFaceColor', 'none', 'MarkerEdgeColor', [0.7 0.7 0.7]);
    h = stem(x_full(keep), full_result(keep));
    set(h, 'Color', shapeColour{k}, 'MarkerFaceColor', shapeColour{k}, 'MarkerEdgeColor', shapeColour{k});
    nz = keep(full_result(keep) > 0);
    text(x_full(nz), full_result(nz) + 0.9, num2str(full_result(nz)'), 'HorizontalAlignment', 'center');
    hold off;
    xlim([x_full(1) - 0.5, x_full(end) + 0.5]); ylim([0 10]);
    set(gca, 'XTick', x_full);
    title(sprintf('conv2(I, w, ''%s'') = %s  ->  %s', shapes{k, 1}, ...
        mat2str(full_result(keep)), shapes{k, 3}));
end
xlabel('position (grey band = where the original f is, 1..8)');

% ---------------------------------------------------------------------------
% Figure 3: the same idea in 2-D. "Rotate by 180" means flip up-down AND
% left-right. Convolving an image that is a single 1 gives back the kernel
% unchanged; correlation (filter2) gives it rotated by 180 degrees.
K = [1 2 3; 4 5 6; 7 8 9];
impulse = zeros(5); impulse(3, 3) = 1;
conv2D = conv2(impulse, K, 'same');
corr2D = filter2(K, impulse, 'same');

fprintf('\n2-D: conv2 of a single 1 gives K unchanged -> %d;  filter2 gives rot90(K,2) -> %d\n', ...
    isequal(conv2D(2:4, 2:4), K), isequal(corr2D(2:4, 2:4), rot90(K, 2)));

mats   = {K, impulse, conv2D, corr2D};
titles = {{'kernel K', ''}, {'image:', 'a single 1 in the centre'}, ...
          {'conv2(image, K)', 'K comes out UNCHANGED'}, {'filter2 (correlation)', 'K comes out ROTATED 180'}};
fig = figure('Name', '2-D: convolution vs correlation');
for p = 1:4
    subplot(1, 4, p);
    A = mats{p};
    imagesc(A, [0 9]); axis image off; colormap(gray);
    for r = 1:size(A, 1)
        for c = 1:size(A, 2)
            % Dark text on bright cells, white text on dark cells.
            text(c, r, num2str(A(r, c)), 'HorizontalAlignment', 'center', ...
                'Color', [1 1 1] * (A(r, c) < 5), 'FontWeight', 'bold');
        end
    end
    title(titles{p});
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
