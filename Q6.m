clc;
clear;
close;

img = uint8(imread("currency$100.tif"));

figure;
subplot(3, 3, 1); imshow(img); title("Original Image");

for k = 8:-1:1
    plane = uint8(bitand(img, uint8(2^(k-1))) > 0)*255;
    subplot(3, 3, 10-k); imshow(plane); title(["Plane ", num2str(k)]);
end

p = @(n) double(bitand(img, 2^(n-1)))

figure;
subplot(4,1,1); imshow(img); title("Original");
subplot(4,1,2); imshow(uint8(p(8) + p(7))); title("Plane 8, 7");
subplot(4,1,3); imshow(uint8(p(8) + p(7) + p(6))); title("Plane 8, 7, 6");
subplot(4,1,4); imshow(uint8(p(8) + p(7) + p(6) + p(5))); title("Plane 8, 7, 6, 5");