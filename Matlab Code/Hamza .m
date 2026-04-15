clc 
clear all
%%%%%USed the wrong decimal points
mat=[1 73.5 4.16 0.004 0.147 154 7.21 5.51 555 62 11; 2 70.7 3.81 0 0.137 169 7.29 7.58 468 248.3 14; 3 70.2 2.73 0.0025 0.372 1729 7.08 7.9 815 329.9 22.9; 4 70.1 1.01 0 0.187 2055 7.33 8.19 993 224 18; 5 69.6 1.27 0 0.253 0 0 0 0 0 0 ];

%calculate the highest concentration of sulphate 
max_val = 0;                                
row_max = 0;
for k=1:5
    if mat(k,2)> max_val
       max_val = mat(k,2);
       row_max = k;
    end
end    
disp("The highest concentration is : ")
disp(max_val)
disp("The group with the max value is: ")
disp(row_max)

%menu bar
while (1)
answ = menu('examMenu','printData','highestSulphateConcentration','EXIT!');
if answ == 1
    mat
elseif answ == 2
    disp('the highest concentration is: ')
    disp(max_val)
else 
    break;
end
end
 




