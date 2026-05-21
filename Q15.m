clc;
clear;
close();

img = uint8(imread("hickson-compact-group.tif"));
imgNor = double(img)/255;

h = fspecial("gaussian", 151, 21);
filtered = imfilter(imgNor, h, "symmetric");

thre = double(filtered) >= 0.4;

subplot(1,3,1); imshow(img); title("Original Image");
subplot(1,3,2); imshow(filtered); title("Filtered Image");
subplot(1,3,3); imshow(thre); title("Threshold Image");