load('zalando_clustering.mat')

%zalando_plot(items(:,2))

%% b
w = ones(size(items,1),1);

x=2;
W_weight=ones(28,28); W_weight(12:16,:)=x;
w_weight=W_weight(:);
w_weight=w_weight/norm(w_weight);

dist=build_distance(items,w_weight);

% item1
figure(1)
zalando_plot(items(:,1))

% item closest to item1
[sorted_vec,sorted_indices] = sort(dist(1,:),'ascend');
closest_ind = sorted_indices(2);

figure(2)
zalando_plot(items(:,closest_ind))


% item2
figure(3)
zalando_plot(items(:,2))

% item closest to item2
[sorted_vec,sorted_indices] = sort(dist(2,:),'ascend');
closest_ind = sorted_indices(2);

figure(4)
zalando_plot(items(:,closest_ind))

%% c
alpha=0.5;
n = size(dist,1);
for i=1:n
    sgma=std(dist(:,i));
    for j=1:n
        W(i,j)=exp(-alpha*dist(i,j)^2/sgma^2);
    end
end
W=W-diag(diag(W));
W=(W+W')/2; % We want an undirected graph

% degree matrix
D=zeros(size(W,1));
for i=1:n
    D(i,i)=sum(W(i,:));
end

%spectral clustering
L = D-W; %unnormalized laplacian

[eigvecs, eigvals] = eig(L);

%U = eigvecs(:,1:k); %first k eigenvectors of L

v2 = eigvecs(:,2); %second eigenvectors of L - RATIO CUT

figure
plot(v2/norm(v2),'*')
ylim([-0.0005,0.002])

%% d
tau = median(v2);
clusters = zeros(n,1);
equals = zeros(n,1);

for i = 1:n
    if v2(i) > tau
        clusters(i) = 1;
    else
        clusters(i) = 2;
    end

    if clusters(i) == correct(i)
        equals(i) = 1;
    end
end

percentage_equals = sum(equals)/n

%% e

c1 = [];
c2 = [];

figure

for i = 1:n
    if correct(i) == 1
        c1 = [c1;i];
    else
        c2 = [c2;i];
    end
end

ind = [3,13,27,28]; % four items incorrect

for m = 1:4
    
    i = ind(m);
    index = clusters(i);
    
    if index == 1
        c = c1;
    else
        c = c2;
    end

    dist_vec = zeros(length(c),1);  % we put the values of the distances between item i and the items in the other cluster

    for j = 1:length(c)
        dist_vec(j) = dist(i,c(j));
    end

    min = 100000;
    for k = 1:length(dist_vec)
        if dist_vec(k)<min
            min = dist_vec(k);
            ii = c(k);
        end
    end

    % Plot sulla prima riga (immagine originale con classificazione)
    subplot(2, 4, m);
    zalando_plot(items(:,i)) % Mostra l'immagine dell'elemento corrente
    title(sprintf('item %d: correct=%d classified=%d', i, correct(i), clusters(i)));
    
    % Plot sulla seconda riga (immagine del punto più vicino)
    subplot(2, 4, 4 + m);
    zalando_plot(items(:,ii)) % Mostra l'immagine del punto più vicino
    title(sprintf('%d: dist from %d: %.5f', ii, i, dist(i,ii)));

end

%% f

x=2;
W_weight=ones(28,28); W_weight(12:16,:)=x;
w_weight=W_weight(:);
w_weight=w_weight/norm(w_weight);

figure
zalando_plot(w_weight)


