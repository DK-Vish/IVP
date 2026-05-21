clc;
clear;
close();
L = 256;
img = double(imread("pollen-lowcontrast.tif"))

streached = (img - min(img(:))) / (max(img(:)) - min(img(:))) * (L - 1);
threshold = double(img >= mean(img(:))) * (L - 1)

subplot(1, 3, 1); imshow(uint8(img)); title("Original Image")
subplot(1, 3, 2); imshow(uint8(streached)); title("Streached Image")
subplot(1, 3, 3); imshow(uint8(threshold)); title("Threshold Image")