function [g, c, ceq] = seminfcon(q)
    % Initialize output
    c = [];
    ceq = [];
    
    % Parameters
    n = 5;
    d = 5;
    t = 2;
    dim = 3;
    radius = 300;
    v = 400 * ones(1, n);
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
    
    % Calculate directions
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
    
    % Initial positions
    x0 = -radius * u;
    % Initialize inequality constraints
    g = [];
    
    % Iterate over all unique pairs (i, j) with i ≠ j
    processed_pairs = zeros(n, n);

    for i = 1:n
        for j = 1:n
            if i ~= j && processed_pairs(i, j) == 0
                processed_pairs(i, j) = 1;
                processed_pairs(j, i) = 1; % Mark (j, i) as processed too
            
            % Compute terms
                term1 = (v(i) * u(i, 1) * q(i) - v(j) * u(j, 1) * q(j))^2 + ...
                        (v(i) * u(i, 2) * q(i) - v(j) * u(j, 2) * q(j))^2 + ...
                        (v(i) * u(i, 3) * q(i) - v(j) * u(j, 3) * q(j))^2;

                term2 = -(((x0(i, 1) - x0(j, 1)) * (v(i) * u(i, 1) * q(i)) - ...
                        (x0(i, 1) - x0(j, 1)) * (v(j) * u(j, 1) * q(j))) + ...
                        ((x0(i, 2) - x0(j, 2)) * (v(i) * u(i, 2) * q(i)) - ...
                        (x0(i, 2) - x0(j, 2)) * (v(j) * u(j, 2) * q(j))) + ...
                        ((x0(i, 3) - x0(j, 3)) * (v(i) * u(i, 3) * q(i)) - ...
                        (x0(i, 3) - x0(j, 3)) * (v(j) * u(j, 3) * q(j))));

                term3 = ((x0(i, 1) - x0(j, 1))^2 + ...
                        (x0(i, 2) - x0(j, 2))^2 + ...
                        (x0(i, 3) - x0(j, 3))^2);

                % Add constraints to g
                g(end+1) = -(term1 * t^2 - 2 * term2 * t + term3 - d^2);
                g(end+1) = -((term3 - d^2) * (term1 * t^2 - 2 * term2 * t + term3) - (term2 * t - term3)^2);
                g(end+1) = -(term3 - d^2);
                %g(end+1) = -abs(q(i)*v(i)-400)-1;
            end
        end
    end
    % % Plotting the points on a sphere
    % figure;
    % [x, y, z] = sphere;
    % surf(radius*x, radius*y, radius*z, 'FaceAlpha', 0.3); % Plot the sphere
    % hold on;
    % plot3(x0(:,1), x0(:,2), x0(:,3), 'ro'); % Plot the aircraft positions
    % xlabel('X');
    % ylabel('Y');
    % zlabel('Z');
    % title('Aircraft Positions on a Sphere');
    % axis equal;
    % grid on;
    % hold off;
    
end


