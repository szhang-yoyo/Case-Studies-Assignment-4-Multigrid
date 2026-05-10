function x = JacobiSmooth(A, b, x, omega, steps)

D = diag(A);

for k = 1:steps
    r = b - A*x;
    x = x + omega * (r ./ D);
end

end