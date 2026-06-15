load('zalando_items.mat');

%% a
k = linspace(1,30,30);
err_svd = zeros(length(k),1);
err_id = zeros(length(k),1);

for i=1:length(k)

    [U,S,V] = svd(item5);
    VT = V';
    err_svd(i) = norm(item5-U(:,1:i)*S(1:i,1:i)*VT(1:i,:))/norm(item5);

    [C,Z]=ID_col(item5,i);
    err_id(i) = norm(item5-C*Z)/norm(item5);

end

figure(1)
semilogy(k,err_svd)
hold on
semilogy(k,err_id)
grid on
legend('best rank k','id rank k')
title('error comparison best rank vs ID')
xlabel('rank(A_{tilde})=k')
ylabel('relative error')

%% b
[U,S,V] = svd(item5);
[C,Z]=ID_col(item5,3);

% we want to plot (u1,u2,u3) and (c1,c2,c3) using the zalando_plot functio
% given
figure(2)
for i = 1:3
    subplot(1,3,i)
    zalando_plot(item5(:,i))
end

figure(3)
for i = 1:3
    subplot(1,3,i)
    zalando_plot(U(:,i))
end

figure(4)
for i = 1:3
    subplot(1,3,i)
    zalando_plot(C(:,i))
end


