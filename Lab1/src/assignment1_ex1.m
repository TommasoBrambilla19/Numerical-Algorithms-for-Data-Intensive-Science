% b
A = [1,2,2003,2005; 2,2,2002,2004; 3,2,2001,2003; 4,7,7005,7012];
m = size(A,1);
n = size(A,2);
p = min(m,n);
[V,err,Q,R] = alg1(A,p);
jj = linspace(1,p,p);

figure(1)
semilogy(jj,err)
grid on
title("error of algorithm 1")
xlabel("j")
ylabel("||A_j||")

% c
A_c = load_mat_hw1(1000,100);
m = size(A_c,1);
n = size(A_c,2);
p = min(m,n);
[V,err,Q,R] = alg1(A_c,p);
jj = linspace(1,p,p);

figure(2)
semilogy(jj,err)
grid on
title("error of algorithm 1")
xlabel("j")
ylabel("||A_j||")

% d
[V,err,Q,R] = alg1_greedy(A_c,p);
jj = linspace(1,p,p);

figure(3)
semilogy(jj,err)
grid on
title("error of algorithm 1 greedy")
xlabel("j")
ylabel("||A_j||")