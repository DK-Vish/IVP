clc;
clear;
close();

img = uint8(imread("testpattern1024.tif"));

box_out = filter2(ones(71)/71^2, img, "same");
gaus_out = filter2(fspecial("gaussian", 151, 25), img, "same");

subplot(1, 3, 1); imshow(img); title("Original Image")
subplot(1, 3, 2); imshow(uint8(box_out)); title("Box Filter Image")
subplot(1, 3, 3); imshow(uint8(gaus_out)); title("Gausian Filter Image")

