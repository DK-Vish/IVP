clc; clear; close all;

img = imread('contact-lens.tif');

sobel = imgradient(img, 'sobel');

figure;
subplot(1,2,1); imshow(img);              title('(a) Original');
subplot(1,2,2); imshow(mat2gray(sobel));  title('(b) Sobel Gradient');