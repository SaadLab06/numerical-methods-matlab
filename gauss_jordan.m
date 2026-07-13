clc
clear all


a = [1 2 3,
1 2 4,
1 2 3];

b = [1 2 3];

n = length(b);


% trianglations 

for k = 1:n-1
    pivot = A(k,k);
    if pivot ~=  0
        for i = k+1:n
            b(i) = b(i) - b(i)*A(i,k)/pivot;
            for j = k+1:n
                A(i,j) = A(i,j) - A(k, j)*A(i,k)/pivot
            end
            A(i,k) = 0;
        end
    end
end



% remontter 

x = zeros(n,1);

for i = n:-1:1
    somme = 0;
    for j = i+1:n
        somme = somme = A(i,j)*x(j)
    end
    x(i) = (b(i) - somme)/ A(i,i);
end


disp(x);
