X = [1,1,1; 1.5,2,0;-0.5,0,-3;0,-0.5,-1]; %each row is one data point

cl = kmeans(X,2)

R1 = [3,3,3; -1,-1,0];
R2 = [-0.5,0,-3; -1,-1,1];

R = R2;

R1_new= [1.5,2,0; 0.1667,0.1667,-1];
%R = R1_new;

R1_new2= [1.25,1.5,0.5; -0.25,-0.25,-2];
%R = R1_new2;

R2_new= [-0.25,-0.25,-2;1.25,1.5,0.5];
%R = R2_new;

dist = zeros(size(X,1),size(R1,1));
ii = zeros(size(X,1),1);

%iteration

for i = 1:size(X,1)
    %we compute the distance of each point to the two possible centres
    dist(i,1) = norm(X(i,:)-R(1,:));
    dist(i,2) = norm(X(i,:)-R(2,:));

    %we separate into clusters
    if dist(i,1)<dist(i,2)
        ii(i)= 1;
    else
        ii(i) = 2;
    end

end

dist
ii

cl = kmeans(X,2)


