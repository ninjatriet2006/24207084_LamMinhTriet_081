function result = Lagrange(xa, ya, x)
% Tinh gia tri noi suy bang da thuc Lagrange (Giao trinh trang 32-33)
if length(xa) ~= length(ya)
    error('Mang xa va ya phai co cung so phan tu.');
end
if length(unique(xa)) ~= length(xa)
    error('Cac gia tri xa khong duoc trung nhau.');
end

n = length(xa);
tong = 0;
for i = 1:n
    tich = ya(i);
    for j = 1:n
        if i ~= j
            tich = tich * (x - xa(j)) / (xa(i) - xa(j));
        end
    end
    tong = tong + tich;
end
result = tong;
end