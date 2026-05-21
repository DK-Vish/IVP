clc; clear; close all;

img = imread('circuitboard-saltandpep.tif');
gauss = uint8(imfilter(img, fspecial('gaussian',19,3), 'symmetric'));

med = medfilt2(img, [7 7]);

figure;
subplot(1,3,1); imshow(img);   title('(a) Salt & Pepper Noise');
subplot(1,3,2); imshow(gauss); title('(b) Gaussian 19x19, sigma=3');
subplot(1,3,3); imshow(med);   title('(c) Median 7x7');