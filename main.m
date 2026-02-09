clc; clear; close all;

% ================= USER CONFIGURABLE PARAMETERS =================
audioFile1 = 'voice1.wav';
audioFile2 = 'voice2.wav';

TARGET_FS = 16000;

FIR_ORDER = 101;
IIR_ORDER = 6;

MIXING_MATRIX = [1 0.6; 0.4 1];
% ================================================================

% -------- File existence check --------
if ~isfile(audioFile1) || ~isfile(audioFile2)
    error('Input audio file(s) not found.');
end

% -------- Read audio --------
[x1, fs1] = audioread(audioFile1);
[x2, fs2] = audioread(audioFile2);

x1 = mean(x1,2);
x2 = mean(x2,2);

% -------- Resampling --------
if fs1 ~= TARGET_FS
    x1 = resample(x1, TARGET_FS, fs1);
end
if fs2 ~= TARGET_FS
    x2 = resample(x2, TARGET_FS, fs2);
end
fs = TARGET_FS;

% -------- Input validation --------
if isempty(x1) || isempty(x2)
    error('Audio data invalid or empty.');
end

x1 = x1 / max(abs(x1));
x2 = x2 / max(abs(x2));

% -------- Synchronize length --------
L = min(length(x1), length(x2));
x1 = x1(1:L);
x2 = x2(1:L);

% -------- Original sources --------
S_original = [x1'; x2'];

% -------- FIR preprocessing --------
x1_f = preprocessing_fir(x1, fs, FIR_ORDER);
x2_f = preprocessing_fir(x2, fs, FIR_ORDER);

% -------- Mixing --------
[Xmix, A] = mixing_model(x1_f, x2_f, MIXING_MATRIX);
% -------- Z-domain system analysis --------
zdomain_analysis(A);


% -------- FFT Analysis --------
fft_analysis(Xmix, fs);

% -------- ICA Toolbox check --------
if exist('fastica','file') ~= 2
    error('FastICA toolbox not installed.');
end

% -------- ICA Separation --------
S_est = ica_separation(Xmix);

% -------- IIR Post-processing --------
S_clean = postprocessing_iir(S_est, fs, IIR_ORDER);

% -------- Spectrogram --------
spectrogram_analysis(Xmix, S_clean, fs);

% -------- Performance evaluation --------
snr_evaluation(S_original, S_clean);

% -------- Architecture discussion --------
dsp_architecture_analysis();

% -------- Visualization --------
results_visualization(x1, Xmix, S_clean, fs);

disp('FINAL DSP PROJECT EXECUTION COMPLETED');
