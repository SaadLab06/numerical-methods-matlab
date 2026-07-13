% === Programme principal ===
clc; clear
f  = @(x) x.^3 - 4*x + 1;
df = @(x) 3*x.^2 - 4;

% 1) Verification graphique sur [0, 0.5]

x = linspace(0, 0.5, 1000);
figure; plot(x, f(x), 'b-', 'LineWidth', 2); grid on
hold on; plot(x, zeros(size(x)), 'k--');
xlabel('x'); ylabel('f(x)');
title('f(x) = x^3 - 4x + 1');

% 2) Resolution Newton-Raphson
x0 = 0.25; eps = 0.0001;
[racine, n] = MyNewton(f, df, x0, eps);
fprintf('Racine approchee : %.6f en %d iterations\n', racine, n);