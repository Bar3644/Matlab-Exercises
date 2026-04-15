clc

time = 1960:2019;
plot(time,Belgium);
grid on;

figure;
plot(time, France);
grid on;

figure;
plot(time,Germany)
grid on;

figure;
hold on;
plot(time,Belgium);
plot(time, France);
plot(time,Germany)
