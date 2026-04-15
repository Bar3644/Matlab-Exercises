%Loops FOR
clear all
clc
%FOR loops run through a set amount of iterations which we can set. In this
%case we start at one and end at 10 incrementing with one automatically
for x = 1:10
    disp("We are now at iteration ");
    x
end

count = 0;

%We can also use if statements withing the for loop.
for x = 1:10
    %We can use the x variable as in an index placement for our array.
    y(x) = x^2 - 3*x + 4;
    if (y(x) == 2)
        disp("The answer is 2"),
        count = count + 1;
    end
end


%Loop WHILE loop. The while loop runs over and over again until a certain
%condition is not met. In this case the while loop will run until x is no
%longer smaller than 10
x = 0;
while (x < 10)
    x
    disp("The value of x is smaller than 10");
    if (x==5)
        disp("The value is 5");
        %We can use the break command to prematurely end the loop
        break;
    end
% We have to increment the value of x, as the while loop does not do this
% automatically
    x = x + 1;
end