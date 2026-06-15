function [V,err,Q,R] = alg1_greedy(A,p)
Q = [];
R = [];
err = zeros(p,1);
V = A;

for j = 1:p
    i = argmax_clmn(V);
    w_j = V(:,i);
    q_j = w_j/norm(w_j);
    Q = [Q,q_j];
    r_jT = q_j'*V;
    R = [R;r_jT];
    V = V-q_j*r_jT;
    err(j) = norm(V);
end
