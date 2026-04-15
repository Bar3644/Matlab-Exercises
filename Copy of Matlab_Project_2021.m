%Matlab project of 2021
%First function y = 5x^3-16x^2+sqrt(x)-16
x = 0:20;

y = 5*x.^3 - 16*x.^2 + sqrt(x) - 16;

plot(x,y);
grid on;


%Second Function y = 16x^4 - 3x^3 + 2x^2 - x -25
x = -5:0.1:5;

y = 16*x.^4 - 3*x.^3 + 2*x.^2 - x - 25;

plot(x,y);
grid on;