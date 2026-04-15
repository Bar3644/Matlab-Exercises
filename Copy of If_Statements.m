%Comparitors > < == >= <=
clear all
clc
%Give x an initial value
x = 10;
%If statement to check if x is below 10
if (x < 10)
    %If condition is met execute this code
    disp("It is smaller than 10");
    vari = 10;
end
%Ask the user for input and save it in the variable in
in = input("Give me a number ");

if (in < 10)
    %If in is smaller than 10 execute this code
    disp("It is smaller than 10");
    %vari = 10;
else 
    %If it is not do this:
    disp("It is greater than 10");
    %notv = 9;    
end


in = input("Give me a number ");

%We can have as many elseif statements as we want, but remember that they
%work in an hierachy. This runs from top to bottom. If the first condtions
%is met the others won't be evaluated
if (in == 5)
    disp("It is equal to 5");
    %vari = 10;
elseif  (in == 4)
    disp("It is equal to 4");
    %notv = 9; 
elseif  (in < 10)
    disp("It is smaller than 10");
else
    disp("The number is not 4 or 5 but greater than 10");
end

in = input("Give me a number ");

%We can us the AND condition &&. This means that all the conditions have to
%be met for the if statement to execute.
if ((in < 50) && (in > 10)&&(x==5)) 
    
    disp("It is within the range ");
    
else 
    
    disp("It is not in the range");
        
end

in = input("Give me a number ");

%We can use the OR operator ||. This means that only one condition has to
%be met for the if statement to execute.
if ((in < 50) || (in == 60)||(in == 55)) 
    
    disp("It is within the range ");
    
else 
    
    disp("It is not in the range");
        
end