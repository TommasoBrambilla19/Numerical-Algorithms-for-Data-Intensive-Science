%% a SVD
A = load_mat_hw1(1000,100);
[U,S,V] = svd(A);
VT = V';
rank = 0;
err = zeros(100,1);

for k = 1:min(size(S,1),size(S,2))
    X = U(:,1:k)*S(1:k,1:k)*VT(1:k,:);
    err(k) = norm(A-X);
    if err(k)<=10^(-10)
        rank1 = k;
        break
    end
end

%% b

for k = 1:min(size(S,1),size(S,2))
    [V,err,Q,R] = alg1_greedy(A,k);
    [U_hat,S,V] = svd(R);
    U = Q*U_hat;
    VT = V';
    X = U*S*VT;
    err(k) = norm(A-X);
    if err(k)<=10^(-10)
        rank2 = k;
        break
    end
end

