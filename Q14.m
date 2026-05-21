clc;
clear;
close();

img = uint8(imread("testpattern4096.tif"));
h1 = fspecial("gaussian", 187, 31);
h2 = fspecial("gaussian", 725, 125);
titles = {"187x187", "725x725"};
subplot(1, 3, 1); imshow(img); title("Original Image")
for i = 1:2
    if(i == 1)
        out = filter2(h1, img, "same");
    else
        out = filter2(h2, img, "same");
    end
    subplot(1, 3, i+1); imshow(uint8(out)); title(titles{i});
end