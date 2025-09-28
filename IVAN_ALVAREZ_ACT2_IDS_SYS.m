% Configuración
fs = 1000;             % Frecuencia de muestreo (Hz)
t = -1:1/fs:1;         % Vector de tiempo de -1 a 1 segundo

% ----- Señal Escalón -----
escalon = double(t >= 0);
E = fftshift(fft(escalon));
f = (-length(E)/2:length(E)/2-1)*(fs/length(E));

figure;
subplot(2,1,1);
plot(t, escalon);
title("Señal Escalón");
xlabel("Tiempo [s]");
ylabel("Amplitud");

subplot(2,1,2);
plot(f, abs(E));
title("FFT - Magnitud del Escalón");
xlabel("Frecuencia [Hz]");
ylabel("|X(f)|");

% ----- Pulso rectangular -----
pulso = double(abs(t) < 0.2);
P = fftshift(fft(pulso));

figure;
subplot(2,1,1);
plot(t, pulso);
title("Pulso Rectangular");
xlabel("Tiempo [s]");
ylabel("Amplitud");

subplot(2,1,2);
plot(f, abs(P));
title("FFT - Magnitud del Pulso");
xlabel("Frecuencia [Hz]");
ylabel("|X(f)|");

% ----- Senoide 5 Hz -----
f0 = 5;                 % Frecuencia fundamental (Hz)
senoide = sin(2*pi*f0*t);
S = fftshift(fft(senoide));

figure;
subplot(2,1,1);
plot(t, senoide);
title("Señal Senoidal (5 Hz)");
xlabel("Tiempo [s]");
ylabel("Amplitud");

subplot(2,1,2);
plot(f, abs(S));
title("FFT - Magnitud de la Senoide");
xlabel("Frecuencia [Hz]");
ylabel("|X(f)|");