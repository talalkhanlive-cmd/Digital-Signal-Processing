%% Low-Light Image Enhancement Using a Pretrained Network
clear; clc; close all;
rng(0); % Repeatable noise for comparisons

%% 1. Download pretrained network if needed
projectDir = fileparts(mfilename('fullpath'));
dataDir = fullfile(tempdir, "Sony2025");
if ~exist(dataDir, "dir")
    mkdir(dataDir);
end
modelFile = fullfile(dataDir, "trainedLowLightCameraPipelineNet.mat");
if ~isfile(modelFile)
    fprintf("Downloading pretrained low-light model...\n");
    modelURL = "https://ssd.mathworks.com/supportfiles/" + ...
        "vision/data/trainedLowLightCameraPipelineDlnetwork.zip";
    zipFile = fullfile(dataDir, "trainedLowLightCameraPipelineDlnetwork.zip");
    websave(zipFile, modelURL);
    unzip(zipFile, dataDir);
end

%% 2. Load the pretrained network
load(modelFile, "netTrained");

%% 3. Read the provided dark image
I = imread(fullfile(projectDir, "Example_03.png"));
if size(I,3) == 1
    I = repmat(I,1,1,3);
end
I = I(:,:,1:3);
I = im2single(imresize(I, [512 512]));

%% 4. Prepare the low-light noisy input
% Modification: the image is already dark, so avoid further darkening.
darkFactor = 1.0; % Original value: 0.03
I_dark = I * darkFactor;
I_dark_noisy = imnoise(I_dark, "gaussian", 0, 0.002);

%% 5. Prepare the four-channel simulated RAW input
I_gray = rgb2gray(I_dark_noisy);
rawFake = repmat(I_gray, 1, 1, 4);
input = dlarray(rawFake, "SSCB");

%% 6. Predict the enhanced image (CPU)
out = predict(netTrained, input);
out = squeeze(gather(extractdata(out)));
out = im2uint8(min(max(out,0),1));

%% 7. Display results
fig = figure('Name','Low-Light Image Enhancement','Color','w');
subplot(1,3,1); imshow(I); title('Original dark image');
subplot(1,3,2); imshow(I_dark_noisy); title('Dark + noise');
subplot(1,3,3); imshow(out); title('Enhanced network output');

%% 8. Save results for GitHub
imwrite(out, fullfile(projectDir, "enhanced_result.png"));
exportgraphics(fig, fullfile(projectDir, "comparison.png"), 'Resolution', 200);
fprintf("Results saved in:\n%s\n", projectDir);
