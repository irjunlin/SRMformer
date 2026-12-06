clear all;
clc;

ts = 0;  % Accumulated SSIM
tp = 0;  % Accumulated PSNR
num_samples = 1400;  % Number of test images (1200 for DID-Data, 1400 for DDN-Data)

% Define image directories
truth_dir = './results/target-DDN-png/';  % Ground-truth image directory
recon_dir = './results/DDN-Data/';        % Restored image directory

% Evaluate each image pair
for i = 1:num_samples
    truth_filename = sprintf('%d.png', i);
    recon_filename = sprintf('%d.png', i);

    truth_path = fullfile(truth_dir, truth_filename);
    recon_path = fullfile(recon_dir, recon_filename);

    if ~exist(truth_path, 'file')
        error('Ground-truth image not found: %s', truth_path);
    end
    if ~exist(recon_path, 'file')
        error('Restored image not found: %s', recon_path);
    end

    % Read images as double precision
    x_true = im2double(imread(truth_path));
    x = im2double(imread(recon_path));

    % Convert to YCbCr and extract luminance (Y) channel
    x_true = rgb2ycbcr(x_true);
    x_true = x_true(:, :, 1);

    x = rgb2ycbcr(x);
    x = x(:, :, 1);

    % Compute and accumulate PSNR and SSIM
    tp = tp + psnr(x, x_true);
    ts = ts + ssim(x * 255, x_true * 255);

    if mod(i, 100) == 0
        fprintf('Processed %d/%d images\n', i, num_samples);
    end
end

% Compute and print average metrics
psnr_avg = tp / num_samples;
ssim_avg = ts / num_samples;
fprintf('Average PSNR = %6.4f, Average SSIM = %6.4f\n', psnr_avg, ssim_avg);
