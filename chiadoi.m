function [c, n] = chiadoi(fx, a, b, saiso)
% Tim gan dung nghiem theo phuong phap chia doi (Giao trinh trang 22, 24)
if fx(a) == 0
    c = a; n = 0; return;
end
if fx(b) == 0
    c = b; n = 0; return;
end
if fx(a) * fx(b) > 0
    error('fx(a) va fx(b) phai trai dau (fx(a)*fx(b) < 0).');
end

n = 0;
maxLap = 1000;
c = (a + b) / 2;

while true
    c = (a + b) / 2;
    fc = fx(c);
    n = n + 1;

    if fc == 0
        return;
    end

    if fc * fx(a) < 0
        b = c;
    else
        a = c;
    end

    e = b - a;
    if e < saiso
        return;
    end

    if n >= maxLap
        error('Chia doi vuot qua %d lan lap.', maxLap);
    end
end
end