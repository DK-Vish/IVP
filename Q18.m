clc;
clear;
close();

w = [ 1,  1,  1; ...
      1, -8,  1; ...
      1,  1,  1];

img = im2double(imread("moon-blurred.tif"));

laplacian_raw = filter2(w, img, "same");

sharpened_img = img - laplacian_raw;
sharpened_img = max(0, min(sharpened_img, 1));

subplot(2,2,1); imshow(img); title("Original Image");
subplot(2,2,2); imshow(laplacian_raw); title("laplacian Raw Image");
subplot(2,2,3); imshow(sharpened_img); title("Sharpened Image");