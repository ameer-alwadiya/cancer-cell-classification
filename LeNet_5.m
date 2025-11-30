%% extract data
% Define the path to the directory containing images
datasetPath = 'Manually extracted JPEG';  % Update this path as needed

% Create an imageDatastore object to load images
imds = imageDatastore(datasetPath, ...
    'IncludeSubfolders', true, ...
    'LabelSource', 'foldernames', ...
    'FileExtensions', '.jpg');  % Adjust the file extension as necessary

% Define the desired image size
imageSize = [600, 400];  % Adjust the image size as necessary

% Create an augmentedImageDatastore for resizing
augimds = augmentedImageDatastore(imageSize, imds);

% Read a batch of images and labels
[images, labels] = read(augimds);

% Display the size of images and labels
disp(size(images));  % Display size of images
disp(size(labels));  % Display size of labels

%% test the model
