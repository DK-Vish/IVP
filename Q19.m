clc; clear; close all;

img = double(imread('text-dipxe-blurred.tif'));
h   = fspecial('gaussian', 31, 5);
bl  = imfilter(img, h, 'symmetric');
msk = img - bl;
clip = @(x) uint8(max(0, min(x, 255)));

figure;
subplot(2,3,1); imshow(clip(img));        title('(a) Original');
subplot(2,3,2); imshow(clip(bl));         title('(b) Blurred');
subplot(2,3,3); imshow(clip(msk+128));    title('(c) Mask');
subplot(2,3,4); imshow(clip(msk+img));    title('(d) Unsharp k=1');
subplot(2,3,5); imshow(clip(4.5*msk + img));title('(e) Highboost k=4.5');
sgtitle('Figure 3.49 - Unsharp Masking & Highboost Filtering');