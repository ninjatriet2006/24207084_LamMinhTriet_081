function y = TichPhanSimpson38(fx, a, b, N)
% Tich phan Simpson 3/8 tren [a, b] voi N chia het cho 3
if a >= b
    error('Can tich phan phai thoa man a < b.');
end
if N < 3 || floor(N) ~= N || mod(N, 3) ~= 0
    error('Simpson 3/8 yeu cau N la so nguyen duong chia het cho 3 (vd: 3, 6, 9, 12...).');
end

h = (b - a) / N;
tongKhongChia3 = 0;
tongChia3      = 0;
for i = 1:(N - 1)
    if mod(i, 3) == 0
        tongChia3 = tongChia3 + fx(a + i * h);
    else
        tongKhongChia3 = tongKhongChia3 + fx(a + i * h);
    end
end

y = (3 * h / 8) * (fx(a) + fx(b) + 3 * tongKhongChia3 + 2 * tongChia3);
end