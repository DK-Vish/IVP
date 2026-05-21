clc;
clear;
close;
figure;
img1 = im2double(imread("mammogram.tif"));
subplot(1, 2, 1); imshow(img1); title("Original Image");
subplot(1, 2, 2); imshow(1 - img1); title("Negative Image");

figure;
img2 = double(imread("DFT.tif"))
subplot(1, 2, 1); imshow(uint8(img2)); title("DFT Image");

log_tr_img = log(1 + img2);
log_tr_img = log_tr_img/max(log_tr_img(:)) * 255;
subplot(1, 2, 2); imshow(uint8(log_tr_img)); title("Log Transform Image");