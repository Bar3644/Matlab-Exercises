%This code finds all prime numbers
%upto the entered number
clear all;                          %Clear all workspace variables
clc;                                %Clear command window
N=input('Prime Numbers until:');    %User input
%Check if number is smaller than 2, forces to number two
if N<2
    return;
elseif N==2
    disp(2);
    return;
end

%create an array of prime numbers
Pr(1)=2;
Pr(2)=3;
Count=3;

%For loop checking of prime numbers
for i=4:N                   
    C=Check(i);             %Calling a function
    if C==1                 %If the function returns a 1, save number in array
        Pr(Count)=i;
        Count = Count +1;   %Increment array index counter
    end
end

disp(Pr);                   %Display all the array numbers

function C=Check(i)         %Function for checking prime numbers
C=1;
for k=2:(ceil(sqrt(i)))     %Algorithm to check for prime number
    if mod(i,k)==0          %If there is a remainder return a 0 for C
        C=0;
    end
end
end

