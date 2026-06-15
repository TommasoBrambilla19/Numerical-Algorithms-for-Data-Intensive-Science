A =[];

for k=1:56

    filename = sprintf("roundabout_snapshots_%04d.png",k);
    frame_k = imread(filename);
    imfloat=double(frame_k);
    n1=size(imfloat,1); 
    n2=size(imfloat,2); 
    n3=3;
    n=n1*n2*n3;
    v=reshape(imfloat,n,1);
    A = [A,v];

end

k = 5;
err = zeros(1,25);
ss = linspace(1,25,25);

for s=1:25
    [U,S,V] = rand_SVD(A,k,s);
    err(s) = norm(A-U*S*V','fro');
end

figure(1)
semilogy(ss,err)
grid on
title('error of randomised SVD in relation to oversampling parameter')
xlabel('s')
ylabel('err')


tic
[V,err,Q,R] = alg1_greedy(A,k);
toc

tic
[U,S,V] = rand_SVD(A,k,15);
toc