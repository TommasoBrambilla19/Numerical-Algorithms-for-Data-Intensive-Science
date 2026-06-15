load('bengali_cleanup.mat');

%% a

A=imread('bengali_map.png');
figure(1); clf;
imshow(A); hold on;
jv=[102,280,10];
plot(y_coords,x_coords,'r*') % Note: x and y reversed since
figure(2);
% images have swapped x and y axis.
plot(tv,timeseries(jv(1),:),'-'); 
hold on
plot(tv,timeseries(jv(2),:),'--')
plot(tv,timeseries(jv(3),:),'-.')
legend('102','280','10')

%% b
% construction of the distance matrix

n = size(timeseries,1);
dist = zeros(n,n);

for i = 1:n
    for j = (i+1):n
        d = norm(timeseries(i,:)-timeseries(j,:));
        dist(i,j) = d;
        dist(j,i) = d;
    end
end

d_102_280 = dist(102,280)
d_102_10 = dist(102,10)
d_280_10 = dist(280,10)

%% c
% we want to compute the weight matrix by finding, for each row of the dist matrix, the 3 smallest ones (as we are using knn with k=3)
W = zeros(n,n);
k = 2;

for i = 1:n
    [vec_val, vec_ind] = indeces(dist(i,:), k);
    for jj = 1:k
        W(i,vec_ind(jj)) = vec_val(jj);
        W(vec_ind(jj),i) = vec_val(jj);
    end
end

figure(3)
clf; plot(graph(W));

%% d - spectral clustering

k = 7; %number of clusters

% degree matrix
D=zeros(size(timeseries,1));
for i=1:size(timeseries,1)
    D(i,i)=sum(W(i,:));
end

L = D-W; %unnormalized laplacian

[eigvecs, eigvals] = eig(L);

%U = eigvecs(:,1:k); %first k eigenvectors of L

U = eigvecs(:,2); %second eigenvectors of L - RATIO CUT

clusters = kmeans(U,k);


for i= 1:7
    subplot(2,4,i); 
    %figure(3+i); 
    %clf;
    imshow(A); hold on;
        for j = 1:size(clusters)
            if clusters(j) == i
                plot(y_coords(j),x_coords(j),'r*') % Note: x and y reversed since
            end
        end
    title(sprintf('map for cluster %d',i))
    hold off
end

%% map with all the clusters

% map of colors
colors = lines(7); 

imshow(A); hold on;

% legend array
legend_entries = [];

for i = 1:7
    % indices for cluster i
    idx = (clusters == i);
   
    scatter(y_coords(idx), x_coords(idx), 50, colors(i, :), '*'); 
    
    legend_entries(i) = plot(nan, nan, '*', 'Color', colors(i, :), 'MarkerFaceColor', colors(i, :));
end

legend(legend_entries, arrayfun(@(i) sprintf('Cluster %d', i), 1:7, 'UniformOutput', false));
title('map with all the clusters');
hold off;






