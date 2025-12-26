clear all;
close all;
clc;

%%
tot = 1; %total time duration for plot of the message signal
td = 0.002; %time gap between two instances
t = 0:td:tot; %define each time instance. Huge number of points (501) has been consudered to make it continuous look alike
L = length(t);
x= sin(2*pi*t) - sin(6*pi*t); %Message Signal is 1Hz + 3Hz sinusoidal
figure(1);
plot(t,x,'linewidth',2); %tie domain representation
xlabel('time');
ylabel('amplitude');
grid;
title('Input Message signal');

%% Fast Fourier Transform for Message Signal
Lf = length(x);
Lfft = 2^ceil(log2(Lf)+1);
fmax = 1/(2*td);
Faxis = linspace(-fmax,fmax,Lfft);
xfft = fftshift(fft(x,Lfft));
figure(2);
plot(Faxis,abs(xfft));
xlabel('frequency');
ylabel('amplitude');
axis([-50 50 0 300]);
title('Spectrum of Input Message Signal');
grid;

%%
ts = 0.05; 

%sampling period = 0.02; For example: Sampling rate fs = 1/0.02 = 50Hz
%we can try sampling rate = 5 Hz, 10Hz, 50Hz etc as t = 0.2, 0.1, 0.05,
%0.02 sec. Although maximum frequency of x(t) is 3 Hz, Nyquist rate should
%be 6Hz. So, above 6 Hz is suiiable for sampling. However, as observed most
%of the spectrum lies within 10Hz bandwidth. So, minimum sampling rate can
%be set to 2*10 = 20 Hz fror practical purpose. However. for better clarity
%we have choosen 50Hz sampling rate

Nfactor = round(ts/td);
xsm = downsample(x,Nfactor);
%decreases the sampling rate of x by keeping every Nfactor-th sample
%starting with the first sample which in turn denotes the sampled signal
%with fs sampling rate ot ts sampling period or gap
tsm = 0:ts:tot;
figure(3);
stem(tsm,xsm,'linewidth',2)
xlabel('time');
ylabel('amplitude');
grid;
title('Sampled Signal');

%%sampling

%Fast Fourier Transform for sampled signal
xsmu = upsample(xsm, Nfactor);
%FFT for sampled signal
Lfu = length(xsmu);
Lffu = 2^ceil(log2(Lfu)+1);
fmaxu = 1/(2*td);
Faxisu = linspace(-fmaxu,fmaxu,Lffu);
xfftu = fftshift(fft(xsmu,Lffu));
figure(4);
plot(Faxisu,abs(xfftu));
xlabel('frequency');
ylabel('amplitude');
axis([-120 120 0 300/Nfactor]);
title('Spectrum of Sampled signal');
grid;




