function [x1, n] = lap(fx, fp, a, b, saiso)
% Tim gan dung nghiem theo phuong phap lap (Giao trinh trang 22-24)
% Chon xap xi dau x0 bang cach thu hep khoang phan ly nhu chia doi
c = (a + b) / 2;
if fx(c) * fx(a) < 0
    b = c;
else
    a = c;
end
x0 = (a + b) / 2;

n = 0;
maxLap = 1000;

while true
    x1 = fp(x0);
    n = n + 1;

    if ~isfinite(x1)
        error('Phuong phap lap phan ky tai lan lap thu %d.', n);
    end

    if abs(x1 - x0) < saiso
        return;
    end

    if n >= maxLap
        error('Phuong phap lap khong hoi tu sau %d lan lap.', maxLap);
    end

    x0 = x1;
end
end