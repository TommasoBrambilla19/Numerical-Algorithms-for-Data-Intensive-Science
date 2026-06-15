load('hw3_zalando.mat')

for i = 1:5
    figure(i)
    zalando_plot(items(:,i))
end