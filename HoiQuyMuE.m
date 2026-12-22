function [a, b, r2] = HoiQuyMuE(x, y)
% Hoi quy ham mu e: y = a * e^(b*x) (tuyen tinh hoa bang ln, trang 39)
if any(y <= 0)
    error('Hoi quy ham mu e y = a*e^(b*x) yeu cau moi gia tri y > 0.');
end
X = x;
Y = log(y);
[A1, A0, r2] = HoiQuyTuyenTinh(X, Y);
a = exp(A0);
b = A1;
end