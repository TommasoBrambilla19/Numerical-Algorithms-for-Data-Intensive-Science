A =[];

for k=1:27

    filename = sprintf("testbild_snapshots_%04d.png",k);
    frame_k = imread(filename);
    imfloat=double(frame_k);
    n1=size(imfloat,1); 
    n2=size(imfloat,2); 
    n3=3;
    n=n1*n2*n3;
    v=reshape(imfloat,n,1);
    A = [A,v];

end

% c
u = A(:,1);
vt = ones(1,27);
tol = norm(A-u*vt);

% d: approximate SVD, using the cpqr factorization
% this is what we used in exercise 3
err_svdapprox = zeros(min(size(A,1),size(A,2)),1);

for k = 1:min(size(A,1),size(A,2))
    tic
    [V,err,Q,R] = alg1_greedy(A,k);
    [U_hat,S,V] = svd(R);
    U = Q*U_hat;
    toc
    VT = V';
    X = U*S*VT;
    err_svdapprox(k) = norm(A-X);
    if err_svdapprox(k)<=tol
        rank1 = k;
        break
    end
end

% e

tic
[U,S,V] = svd(A,0);
toc

VT = V';

% f
A1_tilde = U(:,1)*S(1,1)*VT(1,:);
diff = norm(A-A1_tilde) %note: lower than toll