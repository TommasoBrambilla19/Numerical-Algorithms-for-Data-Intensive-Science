function [U,S,V] = rand_SVD(A,k,p)
m = size(A,1);
n = size(A,2);

% stage A
G = randn(n,k+p);
Y = A*G;
[Q,R] = qr(Y,0);

% stage B
B = Q'*A;
[U_hat,S_hat,V_hat] = svd(B,'econ');
U_big = Q*U_hat;

U = U_big(:,1:k);
S = S_hat(1:k,1:k);
V = V_hat(:,1:k);