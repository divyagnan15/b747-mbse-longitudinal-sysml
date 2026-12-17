% Phase A verdicts for the Boeing 747-100, Etkin Sec 6.2 (M = 0.8, 40,000 ft).
% Run in MATLAB R2024b: put this file in the current folder, type b747_phase_a_verdicts
A = [-0.006868   0.01395   0         -32.2;
     -0.09055   -0.3151    773.98     0;
      0.0001187 -0.001026 -0.4285     0;
      0          0         1          0];
Cm_alpha = -1.023;  CZ_alpha = -4.920;
ref = [-0.003289 + 0.06723i;  -0.3719 + 0.8875i];   % phugoid, short period

ev = eig(A);  ev = ev(imag(ev) > 0);                 % one root of each pair
r = zeros(2,1);  err = zeros(2,1);
for k = 1:2
    [~, i] = min(abs(ev - ref(k)));  r(k) = ev(i);
    err(k) = 100*max(abs(real(r(k))-real(ref(k)))/abs(real(ref(k))), ...
                     abs(imag(r(k))-imag(ref(k)))/abs(imag(ref(k))));
end
zeta = -real(r)./abs(r);  wn = abs(r);               % row 1 phugoid, row 2 short period
Kn = -Cm_alpha / -CZ_alpha;
inRegion = zeta(2) >= 0.4 && zeta(2) <= 1.1 && wn(2) >= 2.4 && wn(2) <= 3.7;

v = @(c) string(ifelse(c));
fprintf('TC-01 SR-01 Cm_alpha = %.4f             %s\n', Cm_alpha, v(Cm_alpha < 0));
fprintf('TC-02 SR-02 Kn = %.4f                   %s\n', Kn, v(Kn >= 0.05));
fprintf('TC-03 SR-03                              Not evaluated\n');
fprintf('TC-04 SR-04 zeta_sp = %.4f              %s\n', zeta(2), v(zeta(2) >= 0.30 && zeta(2) <= 2.00));
fprintf('TC-05 SR-04 zeta %.4f, wn %.4f rad/s    %s\n', zeta(2), wn(2), v(inRegion));
fprintf('TC-06 SR-05 zeta_ph = %.4f              %s\n', zeta(1), v(zeta(1) >= 0.04));
fprintf('TC-08 SR-07 worst error = %.4f %%        %s\n', max(err), v(max(err) <= 1.0));

% Local functions must come at the end of a MATLAB script.
function s = ifelse(c)
    if c, s = 'PASS'; else, s = 'FAIL'; end
end
