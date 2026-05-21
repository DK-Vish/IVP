clc; clear; close all;

% 1. Load the image and convert to double for calculation
% Replace 'aorta.tif' with your actual filename
img = im2double(imread("angiogram-aortic-kidney.tif")); 

% 2. Define the intensity threshold range [A, B]
% Adjust these fractional values (0.0 to 1.0) based on your specific image
A = 0.55; 
B = 1.00; 

% 3. Approach 1: Binary Intensity Slicing (Middle Image)
% Highlights the range, completely destroys the background
binary_slice = (img >= A & img <= B); 

% 4. Approach 2: Intensity Slicing Preserving Background (Right Image)
% Highlights the range, keeps original background values elsewhere
preserved_slice = img;                 % Copy the original image
preserved_slice(img >= A & img <= B) = 1.0; % Set targeted pixels to pure white

% 5. Display the Results side-by-side
figure('Name', 'Intensity Level Slicing - Aortic Angiogram', 'NumberTitle', 'off');

subplot(1,3,1); imshow(img); 
title('Original');

subplot(1,3,2); imshow(binary_slice); 
title('Binary Slicing');

subplot(1,3,3); imshow(preserved_slice); 
title('Slicing (Preserved Background)');