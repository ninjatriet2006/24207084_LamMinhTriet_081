function y = TichPhanHinhThang(fx, a, b, N)
% Tich phan hinh thang tu ham so fx tren [a, b] voi N doan con (trang 45-46)
if a >= b
    error('Can tich phan phai thoa man a < b.');
end
if N < 1 || floor(N) ~= N
    error('So doan con N phai la so nguyen duong.');
end

h = (b - a) / N;
tong = 0;
for i = 1:(N - 1)
    tong = tong + fx(a + i * h);
end
y = (h / 2) * (fx(a) + fx(b) + 2 * tong);
end