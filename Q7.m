clc; clear; close();

dark = imread("pollen-dark.tif");
light = imread("pollen_light.tif");
lowc = imread("pollen-lowcontrast.tif");
highc = imread("pollen_highcontrast.tif");

img = {dark, light, lowc, highc};
Ititle = {"Dark", "Light", "Low Contrast", "High Contrast"};
figure("Name", "Image + Histogram")
for k = 1:4
    subplot(2, 4, k); imshow(img{k}); title(Ititle{k});
    subplot(2, 4, k+4); imhist(img{k});
end 

figure('Name','Histogram Equalization');
for i = 1:4
    [eq, T] = histeq(img{i});
    subplot(3,4,i);   imshow(img{i}); title(Ititle{i});
    subplot(3,4,i+4); imshow(eq);      title('Equalized');
    subplot(3,4,i+8); plot(T);         title('Transform T(r)');
    xlabel('Input'); ylabel('Output'); axis tight;
end