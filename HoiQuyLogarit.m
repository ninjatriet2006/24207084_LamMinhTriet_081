function [a, b, r2] = HoiQuyLogarit(x, y)
% Hoi quy logarit y = a + b*ln(x)
if any(x <= 0)
    error('Hoi quy logarit yeu cau moi gia tri x > 0.');
end
X = log(x);
Y = y;
[A1, A0, r2] = HoiQuyTuyenTinh(X, Y);
a = A0;
b = A1;
end