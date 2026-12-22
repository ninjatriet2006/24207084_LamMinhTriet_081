function y = TichPhanSimpson(fx, a, b, N)
% Tich phan Simpson 1/3 tren [a, b] voi N doan con chan (trang 45-46)
if a >= b
    error('Can tich phan phai thoa man a < b.');
end
if N < 2 || floor(N) ~= N || mod(N, 2) ~= 0
    error('Simpson 1/3 yeu cau N la so nguyen duong chan (vd: 2, 4, 10...).');
end

h = (b - a) / N;
tongLe = 0;
for i = 1:2:(N - 1)
    tongLe = tongLe + fx(a + i * h);
end

tongChan = 0;
for i = 2:2:(N - 2)
    tongChan = tongChan + fx(a + i * h);
end

y = (h / 3) * (fx(a) + fx(b) + 4 * tongLe + 2 * tongChan);
end