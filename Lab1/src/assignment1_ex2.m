A = [5,-1;5,7];
S = [sqrt(80),0;0,sqrt(20)];
beta = 1/sqrt(2);
V = beta * [1,-1;1,1];
U = [1/sqrt(10),-3/sqrt(10);3/sqrt(10),1/sqrt(10)];

% a
U*U' %it is orthogonal

% b
%using the Eckart-Young Theorem
k = 1;
X = S(1,1)*U(:,1)*V(:,1)'
% fpr theory: err = sigma2 = sqrt(20)
err = norm(A-X)
sqrt(20)

