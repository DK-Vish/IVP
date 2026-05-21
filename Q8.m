clc; clear; close();

img = imread("hidden-symbols.tif");

global_eq = histeq(img);

img_pad = padarray(double(img), [1, 1], "replicate");
[rows, colm] = size(img);
local_eq = zeros(rows, colm);

for i = 1:rows
    for j = 1:colm
        nb = img_pad(i:i+2, j:j+2);
        cdf = cumsum(histcounts(nb(:), (0:256))) / 9;
        local_eq(i, j) = cdf(double(img(i, j))+1)*255;
    end
end

subplot(1, 3, 1); imshow(img); title("Original Image");
subplot(1, 3, 2); imshow(global_eq); title("Global Eq");
subplot(1, 3, 3); imshow(uint8(local_eq)); title("Local Eq");

