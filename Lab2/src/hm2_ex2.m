% the data we are using
n0=5; 
p=3;
randn('seed',0);
c=3;
%c = 3.1; % for point d
A1=randn(n0,p)+c*[1,0,0];
A2=randn(n0,p)+c*[0,1,0];
A3=randn(n0,p)+c*[0,0,1];
A4=[0,0,0];
A=[A1;A2;A3;A4]; %each row is a data point

% using the commands in the help page of canvas, we plot the similarity
% graph
Dist=zeros(size(A,1));
for i=1:size(A,1)
   for j=1:size(A,1)
       Dist(i,j)=norm(A(i,:)-A(j,:));
   end
end

ee = 2.5;  % the value of epsilon given
%ee = 2.8; % for point d

% weight matrix
W=ones(size(Dist));
W(Dist>ee)=0; % Set too far away to
W(Dist==0)=0;  % Avoid an edge to itself

% degree matrix
D=zeros(size(A,1));
for i=1:size(A,1)
    D(i,i)=sum(W(i,:));
end

figure(1)
n=size(W,1);
z=exp(((1:n)-1)*2i*pi/n);
clf;
plot(z,'o','MarkerFaceColor','k'); % Plot all nodes
hold on;

for i=1:size(W,1)
   for j=1:size(W,1)
       if (W(i,j)>0)
            plot([z(i),z(j)],'k');   % Plot edges
       end
   end
end

% plot the graph
figure(2)
clf; plot(graph(W));

% c=2: we see one connected component

% c=3: we see three connected components

%% b - unnormalized Laplacian
L = D-W;
%[eigvecs, eigvals] = eig(L)
eigvals = eig(L)

% c=2: we have one occurrence of lambda=0, so this follows the lemma 2.3.3

% c=3: we have 3 occurrences of lambda=0

%% d
v2 = eigvecs(:,2);
ii = size(v2,1);
i = linspace(1,ii,ii);

figure(3)
plot(i,v2,'*')
xlabel('i')
ylabel('v2(i)')
title('Second eigenvector of L')
grid on
