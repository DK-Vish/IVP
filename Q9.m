clc;
clear;
close();

img = double(imread("hidden-symbols.tif"));
mg = mean(img(:)); sg = std(img(:)); 
c = 22.8; k0 = 0; k1 = 0.1;
[rows, colm] = size(img);

pad = padarray(img, [1, 1], "replicate");
out = img;
for i=1:rows
    for j=1:colm
        nb = pad(i:i+2, j:j+2);
        ms = mean(nb(:)); ss = std(nb(:));
        if((k0*mg<=ms && ms<=k1*mg) && (k0*sg<=ss && ss<=k1*sg))
            out(i, j) = c*img(i, j);
        end
    end
end

subplot(1, 2, 1); imshow(uint8(img)); title("Original Image");
subplot(1, 2, 2); imshow(uint8(min(out, 255))); title("Local Enhancement");