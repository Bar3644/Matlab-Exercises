%Import necessary data from spreadsheet and save it a pop, make sure all
%NAN numbers are taken out. You could use any country's population figures.
clc
x= 1:60;                    %Create an array of 1 - 60
plot(x,Pop);                %Plot data
grid on;                    %Display grid on graph
%I am now creating an equation that fits my data by using the polyfit
%function
eq1 = polyfit(x,Pop,1);     %First order
eq2 = polyfit(x,Pop,2);     %Second order
eq3 = polyfit(x,Pop,3);     %Third order
eq4 = polyfit(x,Pop,4);     %Fourth order
eq5 = polyfit(x,Pop,5);     %Fifth order

%I am going to create new Y data for each of my new equations. Then I am
%going to plot them on the same graph to see how well they fit my data
%First order polynomial
Npop1 = polyval(eq1,x);     %Create new Y data
hold on;                    %Ensures that my graph stays on screen
plot(x,Npop1);              %Plot new data onto same graph

%Second order polynomial
Npop2 = polyval(eq2,x);
hold on;
plot(x,Npop2);

%Third order polynomial
Npop3 = polyval(eq3,x);
hold on;
plot(x,Npop3);

%Fourth order polynomial
Npop4 = polyval(eq4,x);
hold on;
plot(x,Npop4);

%Fifth order polynomial
Npop5 = polyval(eq5,x);
hold on;
plot(x,Npop5);

legend;             %Create a legend for the graph

%I have selected what I think is the best equations for my data. I am going
%to check how my equation behaves with data from the 'future'
x1 = 1:120                  %Original data was from 1 - 60, now up to 120
Npop51 = polyval(eq5,x1);
plot(x1,Npop51);

Npop21 = polyval(eq2,x1);
plot(x1,Npop21);

Npop31 = polyval(eq3,x1);
plot(x1,Npop31);

Npop11 = polyval(eq1,x1);
plot(x1,Npop11);

%The first and third order equations seems to fit the data best. SO i use
%them to see what the population value will be in 2030 or 70.
Pop2030_1 = polyval(eq1,70);
Pop2030_3 = polyval(eq3,70);

%I duplicate the eqaution so that I can modify the one and not lose the
%orignial
Neq1=eq1;
%In the next step I am manipulating my equation. It is a first order
%polynomial and looks like this : aX + b = population
%The equation now becomes: aX + b = 2*population_2019
%aX + b - 2*population_2019 = 0
%I am modifying the polynomial contained in the array. b is contained in
%the array position 2 or Neq1(2). I am merely subtracting the value that is
%double the population in 2019 from it
Neq1(2) = Neq1(2)- 2*Pop(60);
%Now I am using the roots function to find the solution of the eqation
%%aX + b - 2*population_2019 = 0
roots(Neq1);

%I am doing the same thing for the third order polynomial, its constant is
%save in the array position four or Neq3(4)
Neq3=eq3;
Neq3(4) = Neq3(4)- 2*Pop(60);
roots(Neq3)


