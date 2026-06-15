function [i] = argmax_clmn(A)
i = 1;
max = norm(A(:,1));
n = size(A,2);

for j = 1:n
    if norm(A(:,j))>max
        i = j;
        max = norm(A(:,j));
    end
end

end