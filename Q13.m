clc;
clear;
close();

img = uint8(imread("testpattern1024.tif"));

h = fspecial("gaussian", 151, 25);

zeroPad = filter2(h, img, "same");
mirrorPad = imfilter(img, h, "symmetric");
repPad = imfilter(img, h, "replicate");

subplot(1, 4, 1); imshow(img); title("Original Image");
subplot(1, 4, 2); imshow(uint8(zeroPad)); title("Zero Padding");
subplot(1, 4, 3); imshow(uint8(mirrorPad)); title("Mirror Padding");
subplot(1, 4, 4); imshow(uint8(repPad)); title("Replicate Padding");