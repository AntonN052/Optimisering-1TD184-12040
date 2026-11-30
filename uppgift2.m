
load CIRDataSet;
p0 = [1 1 0.1];
[optimized_variables, min_value] = fminsearch(@(p) minimize(p, t, data), p0)

function out_data = minimize(p, t, data)
    a = p(1);
    b = p(2);
    sigma = p(3);
    dt = t(2) - t(1);   % tidssteget, 0.5
    f = cirpdf(data(2:end), dt, data(1:end-1), 0, a, b, sigma); 
    out_data = -sum(log(f)); %Matlab optimizes for minimum, so we just reverse our function and optimize for minimum to find our max.
end

