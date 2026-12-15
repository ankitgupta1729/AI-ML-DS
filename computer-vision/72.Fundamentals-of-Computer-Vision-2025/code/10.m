clc;
clear;
close all;

% Low-pass, high-pass, band-pass and band-reject filters (course allfilters.m).
%
% FREQUENCY = how fast the brightness changes across the image.
%   low frequency  = slow, smooth changes (wide rings, large areas)
%   high frequency = fast changes (thin rings, edges, fine detail, noise)
%
% The test image is a ZONE PLATE: rings that get thinner further from the
% centre, so the distance from the centre IS the frequency:
%   centre = low frequency (wide rings) ... edge = highest frequency.
% That makes it perfect for seeing which frequencies each filter keeps.
%
% Built from two Gaussian blurs, exactly as in the course:
%   LPF = blur with Ig1 (sigma 3)        keeps low,   removes high  (centre)
%   HPF = image - LPF                    keeps high,  removes low   (outside)
%   BPF = blur(sigma 3) - blur(sigma 7)  keeps a middle band        (a ring)
%   BRF = image - BPF                    removes that middle band
% Subtracting removes what the subtracted filter kept, so HPF and BRF are
% the "opposites" of LPF and BPF.

pkg load image

% ---------------------------------------------------------------------------
% The zone plate: 512 x 512 double, values 0..1 (same as the course's).
% z = 0.5 + 0.5*cos(pi * r^2 / K). The ring frequency at distance r from the
% centre is r/K cycles per pixel (one cycle = one white + one black ring).
% K = 2048 gives 0 at the centre and 0.125 at the edge (r = 256): one ring
% pair every 8 pixels, fine enough to show every filter, but not so fine that
% the screen can't draw it (0.5 would be one pixel white, one pixel black).
N = 512;
K = 2048;
[x, y] = meshgrid(-N/2:N/2 - 1);
r = sqrt(x.^2 + y.^2);
zone_plate = 0.5 + 0.5 * cos(pi * r.^2 / K);

% ---------------------------------------------------------------------------
% The course commands.
Ig1 = fspecial('gaussian', [11 11], 3); % small blur
Ig2 = fspecial('gaussian', [43 43], 7); % bigger blur

LPF = imfilter(zone_plate, Ig1, 'same');
HPF = zone_plate - LPF;
BPF = imfilter(zone_plate, Ig1, 'same') - imfilter(zone_plate, Ig2, 'same');
BRF = zone_plate - BPF;

imgs  = {zone_plate, LPF, HPF, BPF, BRF};
names = {'zone plate', 'LPF', 'HPF', 'BPF', 'BRF'};
fprintf('value range of each result (HPF and BPF go negative):\n');
for p = 1:5
    fprintf('  %-10s  %6.3f .. %6.3f\n', names{p}, min(imgs{p}(:)), max(imgs{p}(:)));
end

% ---------------------------------------------------------------------------
% Figure 1: the course's montage, exactly as MATLAB shows it.
% montage does NOT rescale: values below 0 show as black, so the HPF and BPF
% (which are around 0, half negative) look dark and faint.
% Octave's montage takes the images stacked along dimension 4, not a cell array.
figure('Name', 'Course montage (no rescaling)');
montage(cat(4, zone_plate, LPF, HPF, BPF, BRF), 'Size', [2 3]);
title({'montage({zone\_plate, LPF, HPF, BPF, BRF}): order left to right, top to bottom', ...
       'HPF and BPF look dark because their negative values are clipped to black'});

% ---------------------------------------------------------------------------
% Figure 2: each result rescaled with imshow(..., []) and explained.
% Grey = 0 for HPF/BPF, so the rings that remain are the frequencies kept.
titles = {{'zone plate', 'centre = low freq, edge = high freq'}, ...
          {'LPF: blur with sigma 3', 'keeps the CENTRE (low), outer rings gone'}, ...
          {'HPF = image - LPF', 'keeps the OUTER rings (high), centre gone'}, ...
          {'BPF = blur(3) - blur(7)', 'keeps only a MIDDLE ring (band)'}, ...
          {'BRF = image - BPF', 'everything EXCEPT that middle band'}};
figure('Name', 'Low / high / band-pass / band-reject (rescaled)');
for p = 1:5
    subplot(2, 3, p);
    imshow(imgs{p}, []);
    title(titles{p});
end

% Frequency response = how much of each frequency survives (1 = all, 0 = none).
% For the Gaussian kernels it can be computed exactly from the kernel values:
% fspecial's Gaussian is separable, so its response along x is the sum over
% n of g(n)*cos(2*pi*f*n), where g = the kernel summed over its rows.
f  = linspace(0, N/2 / K, 256);         % frequency, cycles per pixel (0 .. 0.125)
g1 = sum(Ig1, 1); n1 = -5:5;
g2 = sum(Ig2, 1); n2 = -21:21;
H1 = cos(2 * pi * f' * n1) * g1';        % Gaussian sigma 3
H2 = cos(2 * pi * f' * n2) * g2';        % Gaussian sigma 7
H  = {H1, 1 - H1, H1 - H2, 1 - (H1 - H2)};

% Measured response from the images: in rings of width 4 pixels, compare how
% much each result still swings up and down with how much the original swings.
% (The DC level, 0.5 for LPF/BRF and 0 for HPF/BPF, is removed first.)
dc   = [0.5, 0, 0, 0.5];
bin  = floor(r / 4) + 1;
keep = r <= 240;                         % skip the outer edge (zero padding)
orig = accumarray(bin(keep), (zone_plate(keep) - 0.5).^2, [], @mean);
rbin = accumarray(bin(keep), r(keep), [], @mean);

subplot(2, 3, 6);
colours = {'b', 'r', [0 0.6 0], [0.6 0 0.8]};
hold on;
for p = 1:4
    plot(f, H{p}, 'Color', colours{p}, 'LineWidth', 2);
end
for p = 1:4
    out  = imgs{p + 1};
    pwr  = accumarray(bin(keep), (out(keep) - dc(p)).^2, [], @mean);
    gain = sqrt(pwr ./ orig);
    plot(rbin(2:2:end) / K, gain(2:2:end), 'o', 'Color', colours{p}, 'MarkerSize', 4);
end
hold off;
grid on; xlim([0 N/2 / K]); ylim([0 1.05]);
xlabel({'frequency (cycles/pixel)', '= distance from the zone plate centre / 2048'});
ylabel('fraction kept');
legend('LPF', 'HPF', 'BPF', 'BRF', 'Location', 'east');
title({'what each filter keeps', 'lines = theory, dots = measured on the image'});

% ---------------------------------------------------------------------------
% Figure 3: one row through the centre, from the centre to the edge.
% Moving right = higher frequency, so you can see where each filter lets the
% wave through and where it flattens it out.
row = N/2 + 1;
cols = row:N;
dist = cols - row;
fig = figure('Name', 'Centre row: where each filter keeps the wave');
for p = 1:5
    subplot(5, 1, p);
    plot(dist, imgs{p}(row, cols), 'k');
    xlim([0 N/2 - 1]); ylim([-0.6 1.1]);
    ylabel(names{p});
    if p == 1
        title('one row from the centre (left, low frequency) to the edge (right, high frequency)');
    end
end
xlabel('distance from the centre (pixels)  ->  higher frequency');

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
