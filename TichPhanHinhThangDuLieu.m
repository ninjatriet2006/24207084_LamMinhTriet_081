function kq = TichPhanHinhThangDuLieu(x, y)
% Tich phan hinh thang tu bang du lieu (x, y)
if length(x) ~= length(y)
    error('Mang x va y phai co cung so phan tu.');
end
n = length(x);
if n < 2
    error('Can it nhat 2 diem du lieu (x, y).');
end

kq = 0;
for i = 1:(n - 1)
    h = x(i + 1) - x(i);
    kq = kq + (h / 2) * (y(i) + y(i + 1));
end
end