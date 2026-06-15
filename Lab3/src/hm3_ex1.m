b = [1;1;2;2];

%fft_out = fftx_new(b);
fftx(b)
fft(b)

%% b

b = [1;1;2;2];

b = tan(2*(1:16)');
[y] = fftx(b)

%% c

p = 12;
nv=2.^(1:p);

P = 50;

t1 = zeros(length(nv),1); % for recursive
t2 = zeros(length(nv),1); % for naive

for ii = 1:length(nv)

    n = nv(ii);
    b = randn(n,1);

    % matrix for naive computation
    FN = zeros(n,n);
    omega = exp(-2i*pi/n);
    for i = 1:n
        for j = 1:n
            FN(i,j) = omega^((j-1)*(i-1));
        end
    end

    t_naive = 0;
    t_rec = 0;

    for k = 1:P
        
        % recursive version
        tic
        [y] = fftx(b);
        t = toc;
        t_rec = t_rec+t;
    
        % naive version
        tic
        y_naive = FN*b;
        t = toc;
        t_naive = t_naive+t;
    
    end

    t1(ii) = t_rec/P;
    t2(ii) = t_naive/P;

end

figure(1)
plot(nv,t1,nv,t2)
legend('FFT','naive')
xlabel('n')
ylabel('CPU time')
grid on

%% d

p = 12;
nv=2.^(1:p);

P = 50;

t1 = zeros(length(nv),1); % for recursive
t2 = zeros(length(nv),1); % for naive
t3 = zeros(length(nv),1); % for new

for ii = 1:length(nv)

    n = nv(ii);
    bb = randn(n/2,1);
    b = zeros(n,1);

    for k = 1:length(bb)
        b(2*k-1) = bb(k);
        b(2*k) = bb(k);
    end

    % matrix for naive computation
    FN = zeros(n,n);
    omega = exp(-2i*pi/n);
    for i = 1:n
        for j = 1:n
            FN(i,j) = omega^((j-1)*(i-1));
        end
    end

    t_naive = 0;
    t_rec = 0;
    t_new = 0;

    for k = 1:P
        
        % recursive version
        tic
        [y] = fftx(b);
        t = toc;
        t_rec = t_rec+t;
    
        % naive version
        tic
        y_naive = FN*b;
        t = toc;
        t_naive = t_naive+t;

        % new improved version for specific structure
        tic 
        [y_new] = fftx_new(b);
        t = toc;
        t_new = t_new+t;
    
    end

    t1(ii) = t_rec/P;
    t2(ii) = t_naive/P;
    t3(ii) = t_new/P;

end

figure(1)
plot(nv,t1,nv,t2,nv,t3)
legend('FFT','naive','improved version')
xlabel('n')
ylabel('CPU time')
grid on