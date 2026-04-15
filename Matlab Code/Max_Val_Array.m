clear all
clc
info = [1 5 10 50;2 4 15 60;3 8 12 33;4 3 11 22];
max_val = 0;                                %Initialise variable
row_max = 0;                                %Initialise variable
for i = 1:4                                 %Loops through all of the rows
    if info(i,4) > max_val                  %Checks the value to the previous max value
        max_val = info(i,4);                %Save the new max value
        row_max = i;                        %Save row index, in this case the group number
    end
end

disp("The max value is : ")
disp(max_val)
disp("The group with the max value : ")
disp(row_max)

