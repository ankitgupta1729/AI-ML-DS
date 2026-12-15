clc;
clear;
close all;

% Logical operations on binary images: AND, OR, XOR, NOT.
%
% A logical operation works pixel by pixel: for every (row, col) it takes the
% value of image1 and the value of image2 at that same pixel and applies the
% rule (AND, OR, XOR) to get the output pixel.
%   1 = true  = WHITE
%   0 = false = BLACK
%
% How to read the figures:
%   - RED outline   = the white rectangle we drew in image1
%   - BLUE outline  = the black rectangle we drew in image2
%   - The two rectangles split the picture into 4 regions, A, B, C and D.
%     In each region both inputs have fixed values, so the output is fixed too.
%     Each region's letter is written on the image, and the caption under the
%     image reads "region: image1,image2 -> output" (NOT: "input -> output").

pkg load image

image1 = zeros(1000, 1500); % all black
image2 = ones(1000, 1500);  % all white

image1(100:500, 100:800) = 1; % white rectangle on black
image2(100:800, 200:500) = 0; % black rectangle on white

% logical AND operation: white only where BOTH images are white
Andop = image1 & image2;

% logical OR operation: white where AT LEAST ONE image is white
ORop = image1 | image2;

% logical XOR operation: white where EXACTLY ONE image is white (they differ)
XORop = xor(image1, image2);

% logical NOT: flips each pixel, white becomes black and black becomes white
NOTimg1 = ~image1;
NOTimg2 = ~image2;

% ---------------------------------------------------------------------------
% The 4 regions made by the two rectangles, with one sample pixel in each.
% [row, col] of the sample pixel is where the label is written.
regionName  = {'A', 'B', 'C', 'D'};
regionPixel = [300,  650;   % A: inside red only            -> image1=1, image2=1
               300,  350;   % B: inside red AND blue        -> image1=1, image2=0
               650,  350;   % C: inside blue only           -> image1=0, image2=0
               900, 1200];  % D: outside both rectangles    -> image1=0, image2=1

% Rectangle outlines as [x y width height] (x = column, y = row).
rect1 = [100, 100, 800 - 100, 500 - 100]; % image1's white rectangle
rect2 = [200, 100, 500 - 200, 800 - 100]; % image2's black rectangle

% ---------------------------------------------------------------------------
% Truth table in the Command Window, read from the real pixel values.
fprintf('Truth table, read from one pixel in each region (1 = white, 0 = black)\n\n');
fprintf('Region | image1 image2 | AND  OR  XOR | NOT image1  NOT image2\n');
fprintf('-------+---------------+--------------+------------------------\n');
for k = 1:4
    r = regionPixel(k, 1);
    c = regionPixel(k, 2);
    fprintf('   %s   |   %d      %d    |  %d    %d    %d  |     %d           %d\n', ...
        regionName{k}, image1(r, c), image2(r, c), ...
        Andop(r, c), ORop(r, c), XORop(r, c), NOTimg1(r, c), NOTimg2(r, c));
end
fprintf('\nAND = 1 only if both are 1 | OR = 1 if any is 1 | XOR = 1 if they differ | NOT flips\n');

% ---------------------------------------------------------------------------
% Figure 1: the two inputs and a colour map of the 4 regions.
regionMap = zeros(1000, 1500, 3);
regionColour = [0.20 0.70 0.20;   % A: image1=1, image2=1  green
                0.90 0.50 0.10;   % B: image1=1, image2=0  orange
                0.35 0.35 0.35;   % C: image1=0, image2=0  grey
                0.20 0.45 0.85];  % D: image1=0, image2=1  blue
in1 = image1 == 1;
in2 = image2 == 1;
regionMask = {in1 & in2, in1 & ~in2, ~in1 & ~in2, ~in1 & in2};
for k = 1:4
    for ch = 1:3
        layer = regionMap(:, :, ch);
        layer(regionMask{k}) = regionColour(k, ch);
        regionMap(:, :, ch) = layer;
    end
end

figure('Name', 'Inputs and the 4 regions', 'Color', [0.85 0.85 0.85]);
inputs      = {image1, image2, regionMap};
inputTitles = {'image1: white rectangle on black', ...
               'image2: black rectangle on white', ...
               'The 4 regions (image1, image2)'};
for p = 1:3
    subplot(1, 3, p);
    imshow(inputs{p});
    hold on;
    rectangle('Position', [0.5 0.5 1500 1000], 'EdgeColor', [0.5 0.5 0.5]); % image border
    rectangle('Position', rect1, 'EdgeColor', 'r', 'LineWidth', 2);
    rectangle('Position', rect2, 'EdgeColor', 'b', 'LineWidth', 2, 'LineStyle', '--');
    if p == 3
        captions = cell(1, 4);
        for k = 1:4
            r = regionPixel(k, 1);
            c = regionPixel(k, 2);
            text(c, r, regionName{k}, 'Color', 'w', 'FontWeight', 'bold', ...
                'FontSize', 12, 'HorizontalAlignment', 'center');
            captions{k} = sprintf('%s: image1=%d, image2=%d', regionName{k}, image1(r, c), image2(r, c));
        end
        text(750, 1080, {[captions{1} '    ' captions{2}], [captions{3} '    ' captions{4}]}, ...
            'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 9);
    end
    hold off;
    title(inputTitles{p});
end

% ---------------------------------------------------------------------------
% Figure 2: every result, with the rectangles outlined, each region lettered
% and a caption "region: image1,image2 -> output" under the image.
results = {Andop, ORop, XORop, NOTimg1, NOTimg2};
resultTitles = {'AND: white only where BOTH are white', ...
                'OR: white where AT LEAST ONE is white', ...
                'XOR: white where they are DIFFERENT', ...
                'NOT image1: image1 flipped', ...
                'NOT image2: image2 flipped'};

fig = figure('Name', 'Logical operations explained', 'Color', [0.85 0.85 0.85]);
subplot(2, 3, 1);
imshow(regionMap);
hold on;
rectangle('Position', rect1, 'EdgeColor', 'r', 'LineWidth', 2);
rectangle('Position', rect2, 'EdgeColor', 'b', 'LineWidth', 2, 'LineStyle', '--');
for k = 1:4
    text(regionPixel(k, 2), regionPixel(k, 1), regionName{k}, 'Color', 'w', ...
        'FontWeight', 'bold', 'FontSize', 12, 'HorizontalAlignment', 'center');
end
hold off;
text(750, 1080, {'red = image1 white rectangle', 'blue = image2 black rectangle'}, ...
    'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 10);
title('The 4 regions');

for p = 1:5
    out = results{p};
    subplot(2, 3, p + 1);
    imshow(out);
    hold on;
    rectangle('Position', [0.5 0.5 1500 1000], 'EdgeColor', [0.5 0.5 0.5]); % image border
    rectangle('Position', rect1, 'EdgeColor', 'r', 'LineWidth', 2);
    rectangle('Position', rect2, 'EdgeColor', 'b', 'LineWidth', 2, 'LineStyle', '--');
    captions = cell(1, 4);
    for k = 1:4
        r = regionPixel(k, 1);
        c = regionPixel(k, 2);
        % Region letter on the image: black on white pixels, white on black ones.
        text(c, r, regionName{k}, 'Color', [1 1 1] * (1 - out(r, c)), ...
            'FontWeight', 'bold', 'FontSize', 12, 'HorizontalAlignment', 'center');
        % Caption under the image: input value(s) -> output value for this region.
        if p <= 3   % AND / OR / XOR use both inputs
            captions{k} = sprintf('%s: %d,%d -> %d', regionName{k}, image1(r, c), image2(r, c), out(r, c));
        elseif p == 4
            captions{k} = sprintf('%s: %d -> %d', regionName{k}, image1(r, c), out(r, c));
        else
            captions{k} = sprintf('%s: %d -> %d', regionName{k}, image2(r, c), out(r, c));
        end
    end
    text(750, 1080, {[captions{1} '      ' captions{2}], [captions{3} '      ' captions{4}]}, ...
        'HorizontalAlignment', 'center', 'VerticalAlignment', 'top', 'FontSize', 10);
    hold off;
    title(resultTitles{p});
end

% Keep the Octave task alive until the last figure is closed.
waitfor(fig);
