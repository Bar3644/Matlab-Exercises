clear all;
clc;
while (1)
answ = menu('Geussing Game','Simple','Complex','EXIT!');
if answ == 1
    num = randi(10);
    disp(num);
    while (1)
        geuss = input("What is your geuss?");
        if (geuss==num)
            disp("You have geussed correctly!")
            break;
        else
            disp("Please try again")
        end
    end
elseif answ == 2
    count = 1;
    num = randi(100);
    disp(num);
    while (1)
        geuss = input("What is your geuss?");
        if (geuss==num)
            disp("You have geussed correctly!")
            disp("The amount of geussses: ")
            disp(count)
            break;
        elseif (geuss < num)
            disp("Geuss Bigger!")
    
        elseif (geuss > num)
            disp("Geuss Smaller!")
        end
        count = count + 1;
    end
else 
    
    break;
end
end

