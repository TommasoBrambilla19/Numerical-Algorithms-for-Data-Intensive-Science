% Compute a semiseparable matrix of size n times n
n=10000;
randn('seed',0);
v=randn(n,1);
D=diag(randn(n,1));
A=v*v'+D;
%v*v' is a rank 1 matrix by definition. We sum a diagonal matrices, so all
%other blocks remain of low rank
x=randn(n,1);

% Build a bisection tree
stopsize=8; % Do not subdivide intervals smaller than this.
% You may want to experiment with smaller or larger stopsize to
% improve performance
[index_dict,child_dict]=bisection_tree(1,n, stopsize);

display('Computed tree');

% HODLR matrix vector multiply
disp('HODLR')
tic
b1 = matvec_hodlr(x, A, v, index_dict, child_dict);
tt1=toc;

% Naive matrix vector multiply
disp('Naive')
tic
b2 = matvec_naive(x, A);
tt2=toc;

disp(['Timing HODLR: ' num2str(tt1)])
disp(['Timing naive: ' num2str(tt2)])

norm(b1-b2) % should be zero

%% c
nn = [1000,1500,2000,2500,3000,3500,4000];
t_naive = zeros(length(nn),1);
t_smat = zeros(length(nn),1);

for i = 1:length(nn)

    n = nn(i);

    randn('seed',0);
    v=randn(n,1);
    D=diag(randn(n,1));
    A=v*v'+D;
    %v*v' is a rank 1 matrix by definition. We sum a diagonal matric, so all
    %other blocks remain of low rank
    x=randn(n,1);
    
    % Build a bisection tree
    stopsize=8; % Do not subdivide intervals smaller than this.
    % You may want to experiment with smaller or larger stopsize to
    % improve performance
    [index_dict,child_dict]=bisection_tree(1,n, stopsize);
    
    display('Computed tree');

    % naive
    tic
    f_naive = @(x) matvec_naive(x, A); % Naive product
    [V,D]=eigs(f_naive,n,3,'sr'); % Compute three eigenvalues
    t_naive(i) = toc;
    
    % HODLR
    tic
    f_smat = @(x) matvec_hodlr(x, A, v, index_dict, child_dict); 
    [V,D]=eigs(f_smat,n,3,'sr');
    t_smat(i) = toc;

end

t_naive
t_smat

%% Naive matrix vector multiplication

function b = matvec_naive(x, A)
n = size(A,1);
b=zeros(n,1);
for i=1:n
    for j=1:n
        b(i)=b(i)+A(i,j)*x(j);
    end
end

end

%% HODLR matrix vector multiplication

function b = matvec_hodlr(x, A, v, index_dict, child_dict)

n = size(A,1);
b=zeros(n,1);

node_keys=keys(index_dict);

for tau=1:length(node_keys)
    
    node_key=node_keys(tau);
    Itau=index_dict(node_key{1});
    if (~isKey(child_dict,node_key))
        b(Itau)=b(Itau)+A(Itau,Itau )*x(Itau); % What goes here?
    else
        children=child_dict(node_key{1});
        
        child1=children(1,:);
        child2=children(2,:);
        Isigma1=index_dict(child1);
        Isigma2=index_dict(child2);
        
        %block1_add=A(Isigma1,Isigma2)*x(Isigma2); % What goes here?
        %block2_add=A(Isigma2,Isigma1)*x(Isigma1);                 % What goes here?


        % optimized
        block1_add=v(Isigma1)*(v(Isigma2)'*x(Isigma2));
        block2_add=v(Isigma2)*(v(Isigma1)'*x(Isigma1));

        b(Itau)=b(Itau)+[block1_add;block2_add];
    end
end

v(Isigma1);
v(Isigma2)'*x(Isigma2);

end





