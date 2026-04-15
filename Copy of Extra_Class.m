clc;
clear all;

%This is an example of a comment

y = 6;                  %Set y equals to 6

%Mathematical operators + - * / 

y = 56 + 3;
x = 43 - 8;
z = 67 / 7;
u = 4 * 11;

t = 5^3
r = 5^-3;

q = power(5,3);

%Array operations
array = [1 , 2 , 3 , 4]
array(4)
po = array.^2
po(3)

array = 1:10;
array_1 = 0: 0.2 : 6;
array_2 = -1 : 0.3 : 7;

array_3 = 4 : -1 : 1;

x = 0:10;
y = x.^2 + x - 4;

plot(x,y);
hold on;
y = x.^3 + x.^2 - 6;

 plot (x,y);
 
 y = 4*x.^3 + x.^2 - 6;
 figure 
 plot(x,y);
 
 hold on;
y = x.^3 + x.^2 - 6;
plot(x,y);
 

%Symbolic toolbox
syms x;

y = 3*x^2 + 3*x - 2;

%Substitute into function y , into x the value of 1
subs(y,x,1)

range = 1:10;
y_n = subs(y,x,range);

plot(range,y_n);

y = (3*x^2)/(3*7*x - 300);

pretty(y)
%Differentiate function y once
diff(y,1);
%Integrate the function y
int(y)
%Create two symbolic variables
syms x y
%Create function with two variables
z = 3*x^2 - 2*y^2 + 5*y
%Partial differentiate towards x
diff(z,x,1)
%Partial differentiate towards y
diff(z,y,1)
