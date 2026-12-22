%% Exercise 1
clear; close all; clc;

A = [1  2 -1  3;
     2  0  2 -1;
    -1  1  1 -1;
     3  3 -1  2];
b = [-8; 13; 8; -1];

solution = A \ b;
disp(solution);

%% Exercise 2
clear; close all; clc;

A = [1 3  4;
     7 8 -4;
     0 4  2];
b = [10; 5; 9];

OperacionesMatriz(A, b);

%% Exercise 3
clear; close all; clc;

matrixSize = input('Indique el tamaño de la matriz: ');
A = randi([0, 9], matrixSize);

evenColumns = A(:, 2:2:end);
mainDiagonal = diag(A);
transposedA = A';

maxValues = max(transposedA);
minValues = min(transposedA);
meanValues = mean(transposedA);
varianceValues = var(transposedA);

disp(A);
disp(evenColumns);
disp(mainDiagonal);
disp(maxValues);
disp(minValues);
disp(meanValues);
disp(varianceValues);

%% Exercise 4
clear; close all; clc;

resultString = strjoin(string(50:-1:1), ' ');
disp("Result: " + resultString);

%% Exercise 5
clear; close all; clc;

maxDim = 100;
rankTimes = zeros(maxDim, 1);
detTimes = zeros(maxDim, 1);

for dim = 1:maxDim
    A = rand(dim);
    
    tic;
    rank(A);
    rankTimes(dim) = toc;
    
    tic;
    det(A);
    detTimes(dim) = toc;
end

figure;

subplot(2, 1, 1);
plot(1:maxDim, rankTimes, '-o', 'LineWidth', 1.5);
title('Rank Computation Time');
xlabel('Matrix Size');
ylabel('Time (s)');
legend('Rank');

subplot(2, 1, 2);
plot(1:maxDim, detTimes, '-o', 'LineWidth', 1.5);
title('Determinant Computation Time');
xlabel('Matrix Size');
ylabel('Time (s)');
legend('Determinant');

%% Exercise 6
clear; close all; clc;

matrices = rand(2, 2, 100);
matrix80 = matrices(:, :, 80);

matrices(:, :, 40) = [5 6; 7 8];
matrix40 = matrices(:, :, 40);

flattenedVector = reshape(matrices, 1, []);

disp(matrix80);
disp(matrix40);
disp(flattenedVector);

%% Exercise 7
clear; close all; clc;

image = imread('niebla_640x456 (1).jpg');
info = whos('image');
bitsPerPixel = (info.bytes * 8) / numel(image);
pixelsAbove128 = sum(image(:) > 128);

fprintf('Bits per pixel: %d\n', bitsPerPixel);
fprintf('Pixels greater than 128: %d\n', pixelsAbove128);

%% Exercise 8
clear; close all; clc;

x = linspace(-5, 5, 100);
y = linspace(-5, 5, 100);
[X, Y] = meshgrid(x, y);

Z = Y .* sin(pi * (X / 5)) + ...
    5 * cos((X.^2 + Y.^2) / 4) + ...
    cos(X + Y) .* cos(3*X - Y) + ...
    sin(X + Y);

figure;

subplot(1, 3, 1);
surf(X, Y, Z);
xlabel('X'); ylabel('Y'); zlabel('Z');
title('Surface');

subplot(1, 3, 2);
mesh(X, Y, Z);
xlabel('X'); ylabel('Y'); zlabel('Z');
title('Mesh');

subplot(1, 3, 3);
contourf(X, Y, Z);
xlabel('X'); ylabel('Y');
title('Contour');

%% Exercise 9
clear; close all; clc;

syms x
expr = x^3 + 3*x - 5;

derivative = diff(expr);
integralExpr = int(expr);
roots = solve(expr);

A = [1  2 -1  3;
     2  0  2 -1;
    -1  1  1 -1;
     3  3 -1  2];
b = [-8; 13; 8; -1];

matrixSolution = linsolve(A, b);

disp(derivative);
disp(integralExpr);
disp(roots);
disp(matrixSolution);
