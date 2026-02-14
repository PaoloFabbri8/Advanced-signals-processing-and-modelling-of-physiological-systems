%Exercise 2
% 1. Create a function that, for a given input vector x, yields the mean and standard deviation (SD) as 
% output (don't use matlab functions, but use equations from statistics!).

function [mean_value, sd_value] = stat(x)
    n = length(x);
    mean_value = sum(x) / n;
    sd_value = sqrt(sum((x - mean_value).^2) / (n - 1));
    output = [mean_value, sd_value];
end


% 2. Write a script that:
% a. produces a random vector x of size [100,1] (use rand function);
x = rand(100,1);

% b. calculates mean and SD of x with the function created in 1;
[mean_x, sd_x] = stat(x);

% c. calculates mean and SD using MATLAB built-in functions mean and std;
mean_x_built = mean(x);
sd_x_built = std(x);

% d. compares the values (calculate the di􀆯erence between paired values);
mean_diff = mean_x - mean_x_built;
sd_diff   = sd_x   - sd_x_built;

% e. displays the values of means, SDs, and di􀆯erences in the command window;
fprintf('Mean (x):    %f\n', mean_x);
fprintf('Mean (built-in):  %f\n', mean_x_built);
fprintf('Mean difference:  %e\n\n', mean_diff);

fprintf('SD (x):      %f\n', sd_x);
fprintf('SD (built-in):    %f\n', sd_x_built);
fprintf('SD difference:    %e\n', sd_diff);

% f. saves the results in a *.mat file.
save('results.mat')