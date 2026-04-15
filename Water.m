%I am importing the global population statistic from the spreadsheet and
%saving it as the variable gpop
clc
%The procedure is the same as for the previous problem. I am drawing the
%population figures. Creating polynomial eqautions that closely fits my
%data. Then i am drawing the resulting graphs onto the original figure.
x= 1:60
plot(x,gpop);
grid on;
eq1 = polyfit(x,gpop,1);
eq2 = polyfit(x,gpop,2);
eq3 = polyfit(x,gpop,3);
hold on;
g1 = polyval(eq1,x);
g2 = polyval(eq2,x);
g3 = polyval(eq3,x);
plot(x,g1);
plot(x,g2);
plot(x.g3);
legend;

%Giving my fitted equations more data to observe their behaviour in the
%'future'
x1=1:100;
g11 = polyval(eq1,x1);
plot(x1,g11);

g21 = polyval(eq2,x1);
plot(x1,g21);

%Average water usage per human
per_l = 3.2;
%Converting total water supply from gallons to liters
tot_w = 326e18* 4.546092;
%Calculating daily water usage by multiplying average daily water usage
%with the total global population.
dom_w = per_l * gpop(60);
%Calculating how many days our water will last with the current population
days = tot_w/dom_w;
%Calculating how many people are needed to consume all the water in one day
pop_w = tot_w/per_l;

%Substituting the total population number into our equation
Neq = eq2;
Neq(3) = Neq(3) - pop_w;    %Setting the equation to zero
days = roots(Neq);          %Finding the roots and the answer

%We are now converting the total domestic water usage, 3.6% , to the total
%global usage.
daily_w = (3.2 * gpop(60))/(3.6/100);
%This comes from the equation:
%(Population * average daily water usage) / Total water = 3.6/100. I
%rearranged the equation to calculate the population:
final = tot_w*3.6/(3.2*100);
Nneq = eq2;
%I then used the final population number into my equation, practically
%setting the equation equal to zero
Nneq(3)= Nneq(3) - final;
%We calcualte the roots of the equation, getting our answer.
roots(Nneq)

