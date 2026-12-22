function [a1, a0, r2] = HoiQuyTuyenTinh(x, y)
% Hoi quy tuyen tinh y = a0 + a1*x (Giao trinh trang 37-40)
if length(x) ~= length(y)
    error('Mang x va y phai co cung so phan tu.');
end
n = length(x);
if n < 2
    error('Can it nhat 2 diem du lieu de hoi quy.');
end

sumx  = 0;
sumy  = 0;
sumxy = 0;
sumx2 = 0;
st    = 0;
sr    = 0;

for i = 1:n
    sumx  = sumx  + x(i);
    sumy  = sumy  + y(i);
    sumxy = sumxy + x(i) * y(i);
    sumx2 = sumx2 + x(i) * x(i);
end

mau = n * sumx2 - sumx * sumx;
if abs(mau) < 1e-12
    error('Du lieu x khong duoc giong nhau hoan toan.');
end

xm = sumx / n;
ym = sumy / n;
a1 = (n * sumxy - sumx * sumy) / mau;
a0 = ym - a1 * xm;

for i = 1:n
    st = st + (y(i) - ym)^2;
    sr = sr + (y(i) - a1 * x(i) - a0)^2;
end

if st == 0
    r2 = 1;
else
    r2 = (st - sr) / st;
end
end