a = black.Strain1;
b = black.Force/6.88; % N/mm^2 = MPa
c = blue.Strain1;
d = blue.Force/6.67; % stress(MPa)
e = red.Strain1;
f = red.Force/6.52;
g = pink.Strain1;
h = pink.Force/8.48;
i = green.Strain1;
j = green.Force/7.39;

blue_length = 18.922;
pink_length = 20.237;
red_length = 17.468;
green_length = 19.266;
black_length = 19.237;

function plot_stress_strain(strain, stress, index1, index2)
    c_sub = strain(index1:index2);
    d_sub = stress(index1:index2);
    T = table(strain, stress);

    % Calculate the linear trendline
    p = polyfit(c_sub, d_sub, 1);  % Linear fit (degree 1)

    extension_value = 0.5;
    px = linspace(min(c_sub), max(c_sub)+extension_value, 100);
    py = polyval(p, px);

    % Offset the trendline along the x-axis by 0.1%
    offset_value = 0.1;
    px_offset = px + offset_value;

    % Evaluate y-values (stress) for the offset trendline
    py_offset = polyval(p, px_offset);

    % Display the trendline equation in the console
    fprintf('Trendline equation: y = %.4fx + %.4f\n', p(1), p(2));
    fprintf("Young's modulus is: %.4f\n", p(1)/10);
    fprintf('Offset trendline equation: y = %.4fx + %.4f\n', p(1)+offset_value, p(2));

    % Plot the data and trendline
    figure; % Scatter plot of the full dataset
    hold on;
    plot(px, py, 'k--', 'LineWidth', 1);  % Plot the trendline (dashed black)
    plot(px_offset, py, 'r--', 'LineWidth', 1);

    subset = T(1:size(strain), :);
    plot(subset.strain, subset.stress, 'b', LineWidth=2)
    

    hold off;
    grid on;
    xlabel('Strain %');
    ylabel('Stress / (MPa)');
    legend("Young's modulus",'0.1% Proof Strength', 'Experimental Data', 'Location', 'best');

end

function plot_linear_part(strain, stress, index1, index2)
    c_sub = strain(index1:index2);
    d_sub = stress(index1:index2);
    
    % Calculate the linear trendline
    p = polyfit(c_sub, d_sub, 1);  % Linear fit (degree 1)
    px = linspace(min(c_sub), max(c_sub), 100);
    py = polyval(p, px);

    % Offset the trendline along the x-axis by 0.1%
    offset_value = 0.1;
    px_offset = px + offset_value;

    % Evaluate y-values (stress) for the offset trendline
    py_offset = polyval(p, px_offset);

    % Display the trendline equation in the console
    fprintf('Trendline equation: y = %.4fx + %.4f\n', p(1), p(2));
    fprintf("Young's modulus: %.4f\n", p(1)/10);
    fprintf('Offset trendline equation: y = %.4fx + %.4f\n', p(1)+offset_value, p(2));

    % Plot the data and trendline
    figure; % Scatter plot of the full dataset
    hold on;
    plot(px, py, 'k--', 'LineWidth', 1);  % Plot the trendline (dashed black)
    plot(px_offset, py, 'r--', 'LineWidth', 1);

    plot(c_sub, d_sub, 'b', LineWidth=2);

    hold off;
    grid on;
    xlabel('Strain %');
    ylabel('Stress / (MPa)');
end

function plot_all_lines(strain1, stress1,strain2, stress2,strain3, stress3,strain4, stress4,strain5, stress5)
    
    line_width = 2;
    figure;    
    hold on;
    plot(strain1, stress1, 'k', 'LineWidth',line_width)
    plot(strain2, stress2, 'b', 'LineWidth',line_width)
    plot(strain3, stress3, 'r', 'LineWidth',line_width)
    plot(strain4, stress4, 'm', 'LineWidth',line_width)
    plot(strain5, stress5, 'g', 'LineWidth',line_width)
    hold off;

end

function find_elongation(strain, stress, length)
    final_length = length*(1+max(strain)/100);
    elongation = (final_length - length)*100/(length);
    fprintf("Elongation = %.4f%%\n", elongation)

    % Used for testing:
    % fprintf("Final length = %.4f\n", final_length)
end

% Display max values
fprintf('UTS blue = %.4f\n', max(d));
fprintf('UTS pink = %.4f\n', max(h));
fprintf('UTS red = %.4f\n', max(f));
fprintf('UTS green = %.4f\n', max(j));
fprintf('UTS black = %.4f\n', max(b));

%plot_stress_strain(c, d, 1, 20); % blue sample
%plot_linear_part(c, d, 1, 20); % blue sample
%plot_stress_strain(g, h, 7, 12); % pink sample
%plot_linear_part(g, h, 7, 12); % pink sample
%plot_stress_strain(e, f, 1, 12); % red sample
%plot_linear_part(e, f, 1, 12); % red sample
%plot_stress_strain(i, j, 1, 18); % green sample
%plot_linear_part(i, j, 1, 18); % green sample
plot_stress_strain(a, b, 3, 18); % black sample
plot_linear_part(a, b, 3, 18); % black sample
%plot_all_lines(a,b,c,d,e,f,g,h,i,j);

find_elongation(c,d,blue_length)
find_elongation(g,h,pink_length)
find_elongation(e,f,red_length)
find_elongation(i,j,green_length)
find_elongation(a,b,black_length)

%TO FUTURE ME:   To find the young's modulus you need to find a roughly 
%                straight segment at the beginning of the curve and 
%                substitute (where numbers are needed as function
%                parameters) the number of the rows for the start and 
%                end point.