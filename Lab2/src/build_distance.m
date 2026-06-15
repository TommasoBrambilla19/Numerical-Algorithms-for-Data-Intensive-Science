function D=build_distance(items,w)
% items: a matrix where every column is an image of length 784
% w a weight vector (784 x 1) for the weighted Euclidean product
n=size(items,2);
D=zeros(n,n);

for i=1:n

    for j = i+1:n
        d = norm(w.*(items(:,i)-items(:,j)));
        D(i,j) = d;
        D(j,i) = d;
    end
 
end