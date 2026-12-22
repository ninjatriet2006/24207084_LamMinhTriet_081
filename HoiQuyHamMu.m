function [a, b, r2] = HoiQuyHamMu(x, y)
% Hoi quy ham mu y = a * x^b (tuyen tinh hoa bang log10, trang 39-40)
if any(x <= 0) || any(y <= 0)
    error('Hoi quy ham mu y = a*x^b yeu cau moi gia tri x > 0 va y > 0.');
end
X = log10(x);
Y = log10(y);
[A1, A0, r2] = HoiQuyTuyenTinh(X, Y);
a = 10^A0;
b = A1;
end