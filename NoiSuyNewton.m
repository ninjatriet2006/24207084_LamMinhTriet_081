function result = NoiSuyNewton(xa, ya, x)
% Noi suy Newton ket hop tinh ty hieu va so hang dang Newton (trang 34-35)
da = ChiaTyHieu(xa, ya);
result = DangNewton(xa, da, x);
end

function result = DangNewton(xa, da, x)
n = length(da);
result = da(n);
for i = (n - 1):-1:1
    result = result * (x - xa(i)) + da(i);
end
end