clc;
clear;
close;

img = uint8(imread("testpattern1024.tif"));
sizes = {3, 11, 21};
titles = {"3x3", "11x11", "21x21"};

subplot(1,4,1); imshow(img); title("Original Image")
for k = 1:3
    h = ones(sizes{k}) / sizes{k}^2;
    out = filter2(h, img, "same");
    subplot(1,4,k+1); imshow(uint8(out)); title(titles{k});
end