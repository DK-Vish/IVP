clc; clear; close();

img1 = im2double(imread("intensity-ramp.tif"));
figure;
subplot(2, 2, 1); imshow(img1); title("Original Image");
subplot(2, 2, 2); imshow(img1.^2.5); title("Monitor Image");
subplot(2, 2, 3); imshow(img1.^(1/2.5)); title("Correction Image");
subplot(2, 2, 4); imshow(img1.^1); title("Corrected Image");

img2 = im2double(imread("aerialview-washedout.tif"));
figure;
subplot(2, 2, 1); imshow(img2); title("Original Image")
subplot(2, 2, 2); imshow(img2.^3.0); title("gamma = 3.0")
subplot(2, 2, 3); imshow(img2.^4.0); title("gamma = 4.0")
subplot(2, 2, 4); imshow(img2.^5.0); title("gamma = 5.0")