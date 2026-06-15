[audio,Fs] = audioread("hw3_terrible_sound_with_hidden_message.ogg");
%sound(audio,16000);

X = fft(audio);
f = (0:length(X)-1) * (Fs / length(X));  % Frequency axis

figure(1)
plot(f, audio);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Frequency Spectrum of Audio Signal');

figure(2)
plot(f, abs(X));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('fft');

X_norm = zeros(size(X));
for i = 1:length(X_norm)
    X_norm(i) = norm(X(i));
end

X_new = X;

for i = 1:length(X_new)

    if X_norm(i) > 7
        X_new(i) = 0;
    end
    
end

%for i = 1:1953
 %   if rem(i,2) == 1
 %       X_new(i*100:(i+1)*100) = 0;
 %   end
%end

audio_new = real(ifft(X_new));
sound(audio_new,16000)

figure(3)
plot(f, abs(X_new));
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('X new');
ylim([0,600])