function d = ChiaTyHieu(xa, ya)
% Tinh bang ty hieu cac cap cho noi suy Newton (Giao trinh trang 34)
if length(xa) ~= length(ya)
    error('Mang xa va ya phai co cung so phan tu.');
end
if length(unique(xa)) ~= length(xa)
    error('Cac gia tri xa khong duoc trung nhau.');
end

n = length(xa);
d = ya;
for i = 1:n
    for j = 1:(i - 1)
        d(i) = (d(j) - d(i)) / (xa(j) - xa(i));
    end
end
end