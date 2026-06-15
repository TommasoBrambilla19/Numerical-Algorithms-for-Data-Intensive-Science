%%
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

%% a
p = 20;
[V,err,Q,R] = alg1_greedy(A,p);
jj = linspace(1,p,p);

figure(1)
semilogy(jj,err)
grid on
title("error of algorithm 1 greedy")
xlabel("j")
ylabel("||A_j||")

%% b
err_b = zeros(p,1);
% we look at the first column
for i = 1:p
    [V,err,Q,R] = alg1_greedy(A,i);
    qrr = Q*R;
    err_b(i) = norm(A(:,1)-qrr(:,1));
end

figure(3)
semilogy(jj,err_b)
grid on
title("error of algorithm 1 greedy on column 1")
xlabel("j")
ylabel("error for column 1")

%% c 
pp = [5,10,20];
figure(2)
for i=1:length(pp)
    [V,err,Q,R] = alg1_greedy(A,pp(i));
    A_approx = Q*R;
    img_new2=reshape(A_approx(:,1),n1,n2,n3);
    im = uint8(img_new2);
    subplot(1,3,i)
    imshow(im);
end

%% d
k = 1;
[V,err,Q,R] = alg1_greedy(A,k);
A_new = Q*R;

makevideo(A_new,n1,n2,'ex6_1.avi')

k = 2;
[V,err,Q,R] = alg1_greedy(A,k);
A_new = Q*R;

makevideo(A_new,n1,n2,'ex6_2.avi')

