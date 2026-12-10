%% noise
noiseVar = 9;      % must equal Variance in the noise block

%% 1 data
A = 2;
if ~exist('noise_all','var')
    noise_all = []; ber_all = []; errs_all = []; bits_all = [];
end
noise_all(end+1) = noiseVar;
ber_all(end+1)   = out.ErrorVec(end,1);
errs_all(end+1)  = out.ErrorVec(end,2);
bits_all(end+1)  = out.ErrorVec(end,3);

%% 2 mat
EbNo = 8*A^2 ./ (2*noise_all);   % Eb/N0 = 8*A^2 / (2*sigma^2)
EbNo_dB = 10*log10(EbNo);
[EbNo_dB, idx] = sort(EbNo_dB);
ber = ber_all(idx);

%% 3 graf
x = 0:0.1:12;
EbNo_theor = 10.^(x/10);
ber_theory = 0.5*erfc(sqrt(EbNo_theor));
figure(1); clf
semilogy(x, ber_theory, 'r-', 'LineWidth', 1.5); hold on
semilogy(EbNo_dB, ber, 'bo-', 'LineWidth', 1.5, 'MarkerFaceColor', 'b');
grid on
xlabel('E_b/N_0, dB'); ylabel('BER');
legend('Theory', 'Model');
title('BER waterfall');
axis([0 12 1e-6 1]);
