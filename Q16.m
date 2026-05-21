clc;
clear;
close();

img = double(imread("checkerboard1024-shaded.tif"));

h = fspecial("gaussian", 501, 150);

shading = imfilter(img, h, "symmetric");
corrected = img ./ shading;
corrected = mat2gray(corrected);
shading = mat2gray(shading);

subplot(1,3,1); imshow(img); title("Original Image");
subplot(1,3,2); imshow(shading); title("Shading Image");
subplot(1,3,3); imshow(corrected); title("Corrrected Image");