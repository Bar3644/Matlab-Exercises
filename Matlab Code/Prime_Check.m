clear all;
clc;

N = input('Find the prime numbers until: ');

if N<2
    return;                                 %End program if it is 1
elseif N==2
    disp(2);                               %End program if it is 2
    return;
end

Prime(1) = 2;
Prime(2) = 3;
Count = 3;
for i = 4 : N
    C = CheckPrime(i);
    if C == 1
        Prime(Count) = i;
        Count = Count + 1;
    end

end
disp(Prime);

%Smart way of finding Primes
function C = CheckPrime(i)
C = 1;
for k = 2 : (ceil(sqrt(i)))
    if mod(i,k) == 0
        C = 0;
    end
end
end

%Lesser smart way
function C = CheckPrimeD(i)
C = 1;
for k = 2 : round(i/2)
    if mod(i,k) == 0
        C = 0;
    end
end
end







