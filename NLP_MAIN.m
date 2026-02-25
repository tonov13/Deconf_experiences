clear all;
clc;

tic
%format long g
n = 5;
q0 = ones(1, n);
myfun = @(q) sum((q - 1).^2);
lb = 0.94 * ones(1, n);
ub = 1.03 * ones(1, n);
A = [];
b = [];
Aeq = [];
beq = [];
% Call fmincon to optimize the objective function subject to constraints
options = optimoptions('fmincon','MaxIterations', 50000, ...
    'TolCon', 1e-100,'TolFun', 1e-100,'TolX', 1e-100, ...  
    'MaxFunctionEvaluations',500000, 'Algorithm', 'interior-point');
[q, fval, exitflag, output] = fmincon(myfun, q0, A, b, Aeq, beq, lb, ub, @seminfcon, options);
% Display the outputs
disp('Optimal q:');
disp(q);
disp(['Objective function value: ', num2str(fval)]);
disp(['Exit Flag: ', num2str(exitflag)]);
disp('Output struct:');
disp(output);

% Access specific fields of the output struct if needed
% For example, the number of function evaluations:
num_evaluations = output.funcCount;
disp(['Number of function evaluations: ', num2str(num_evaluations)]);
disp(q*400)


%Calculate distances between aircraft for the array q in a time span of 2 discretized into 5 intervals
 t = 2;
 num_intervals = 10;
 t1 = linspace(0, t, num_intervals);
 
 phi = [
     0.0513499929093, 0.192322456338;
     0.258417875135, 0.36443702108;
    0.374901295145, 0.414420583874;
    0.416653781551, 0.421554033659;
    0.511852711272, 0.548500629911;
    0.552228086292, 0.614721134383;
    0.875572689638, 0.883512695921;
    0.924538025821, 0.96543273776;
    0.990030598863, 1.05956259913;
    1.09116607341, 1.11900654852;
    1.33519153712, 1.39358927649;
    1.51825064881, 1.52304831425;
    1.610, 1.710;
    1.720, 1.830;
    1.850, 1.950;
    1.990, 2.100;
    2.130, 2.240;
    2.280, 2.390;
    2.430, 2.540;
    2.580, 2.690;
    2.740, 2.840;
    2.900, 3.000;
    3.060, 3.160;
    3.220, 3.320;
    3.380, 3.480;
    3.540, 3.640;
    3.700, 3.800;
    3.860, 3.960;
    4.020, 4.120;
    4.180, 4.280;
    4.340, 4.440;
    4.500, 4.600;
    4.660, 4.760;
    4.820, 4.920
];

d = 5;
dim = 3;
radius = 300;
v = 400 * ones(1, n);

u = zeros(n, dim);
for k = 1:dim
    for i = 1:n
        if k == 1
            u(i, k) = cos(phi(i, 1)) * sin(phi(i, 2));
        elseif k == 2
            u(i, k) = sin(phi(i, 1)) * sin(phi(i, 2));
        else
            u(i, k) = cos(phi(i, 2));
        end
    end
end

x0 = zeros(n, dim);
for k = 1:dim
    for i = 1:n
        x0(i, k) = -radius * u(i, k);
    end
end
% Plotting the points on a sphere
figure;
[x, y, z] = sphere;
surf(radius*x, radius*y, radius*z, 'FaceAlpha', 0.2); % Plot the sphere
hold on;

% Plot aircraft positions (larger markers)
plot3(x0(:,1), x0(:,2), x0(:,3), 'r+', ...
      'MarkerSize', 12, ...       % <-- make points bigger
      'LineWidth', 2);            % <-- thicker marker lines

%Add labels AC1, AC2, ..., ACn
for i = 1:n
    text(x0(i,1), x0(i,2), x0(i,3), ...
        ['  AC', num2str(i-1)], ... % space in front improves readability
        'FontSize', 12, ...
        'FontWeight', 'bold', ...
        'Color', 'k');
end

xlabel('Nautical Miles');
ylabel('Nautical Miles');
zlabel('Nautical Miles');
axis equal;
grid on;
margin = 20;  % how much space around aircraft

xmin = min(x0(:,1)) - margin;
xmax = max(x0(:,1)) + margin;

ymin = min(x0(:,2)) - margin;
ymax = max(x0(:,2)) + margin;

zmin = min(x0(:,3)) - margin;
zmax = max(x0(:,3)) + margin;

axis([xmin xmax ymin ymax zmin zmax])
hold off;
toc