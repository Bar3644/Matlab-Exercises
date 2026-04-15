answ = 1;                       %Initial value for variable
while answ ~=3                  %STart of while loop, dependant on menu outcome
    clear all
    clc
%Display a menu with three options
    answ= menu('Choose your game!','1. Simple Game','2. Complex game','3. Exit');
%Check which button was pressed
    if answ == 1  
%Create a random number between 0 - 10
        g1 = randi(10);
%Infinite while loop until correct guess
        while 1
%Ask user for a guess
            g = input('Enter your guess between 1 and 10 ');
%Check if guess was correct
            if g == g1
                disp('You guessed correctly');
                pause(2);           %Pause the program for 2 seconds
                break;              %Break out of while loop
            else
                disp('Try again');
            end 
        end
%Check if button 2 was pressed
    elseif answ ==2
%Create random integer from 1 - 100
        g1 = randi(100);
%Infinite while loop until correct guess
        while 1
            g = input('Enter your guess between 1 and 100 ');  
            if g == g1          %Check users guess
                disp('You guessed correctly');
                pause(2);
                break;          %Break out of loop
            elseif g>g1         %Check if guess was too big
                disp('Try lower');
            elseif g<g1         %Check if guess was too small
                disp('Try higher');
            end        
        end
    end
end