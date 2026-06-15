%function that provides the indeces of the three smallest values in a given vector
function [vec_val, vec_ind] = indeces(vec, k)

[sorted_vec,sorted_indices] = sort(vec,'ascend');

vec_val = sorted_vec(2:k+1); %because in this case the smallest one is always 0
vec_ind = sorted_indices(2:k+1);

end