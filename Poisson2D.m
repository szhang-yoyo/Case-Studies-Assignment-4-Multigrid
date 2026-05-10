function A = Poisson2D(n)

e = ones(n,1);

T = spdiags([-e 4*e -e], -1:1,n, n);
I = speye(n);

S = spdiags([-e -e], [-1 1], n, n);

A = kron(I,T) + kron(S,I);

end