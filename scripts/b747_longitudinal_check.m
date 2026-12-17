% Etkin B747 longitudinal check (Sec 6.2, M = 0.8, 40,000 ft).
% Expected: phugoid error 0.0147 %, short period error 0.0120 %, SR-07 worst 0.0147 %.
A = [-0.006868  0.01395   0       -32.2;
     -0.09055  -0.3151    773.98   0;
      0.0001187 -0.001026 -0.4285   0;
      0          0         1        0];
ref.phugoid = -0.003289 + 0.06723i;  ref.short = -0.3719 + 0.8875i;
ev = eig(A);  ev = ev(imag(ev) >= 0);
modes = fieldnames(ref);  worst = 0;
for k = 1:numel(modes)
    [~, i] = min(abs(ev - ref.(modes{k})));  r = ev(i);
    err = 100*max(abs(real(r)-real(ref.(modes{k})))/abs(real(ref.(modes{k}))), ...
                  abs(imag(r)-imag(ref.(modes{k})))/abs(imag(ref.(modes{k}))));
    fprintf('%s: root %.6f %+.6fi  zeta %.4f  wn %.4f rad/s  error %.4f %%\n', ...
        modes{k}, real(r), imag(r), -real(r)/abs(r), abs(r), err);
    worst = max(worst, err);
end
fprintf('eigenvalueMatchError = %.4f %% (SR-07 limit 1 %%)\n', worst);
