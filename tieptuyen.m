function [x1, n] = tieptuyen(fx, a, b, saiso)
% Tim gan dung nghiem theo phuong phap tiep tuyen / Newton (Giao trinh trang 23-24)
h = 1e-5;
df  = @(x) (fx(x + h) - fx(x - h)) / (2 * h);
d2f = @(x) (fx(x + h) - 2 * fx(x) + fx(x - h)) / (h^2);

% Chon xap xi dau x0 de f(x0) * f''(x0) > 0 (trang 23)
if isfinite(fx(a)) && isfinite(d2f(a)) && fx(a) * d2f(a) > 0
    x0 = a;
elseif isfinite(fx(b)) && isfinite(d2f(b)) && fx(b) * d2f(b) > 0
    x0 = b;
else
    x0 = (a + b) / 2;
end

n = 0;
maxLap = 1000;

while true
    fval  = fx(x0);
    dfval = df(x0);

    if ~isfinite(fval) || ~isfinite(dfval)
        error('Ham so hoac dao ham khong xac dinh tai x = %.6g.', x0);
    end
    if abs(dfval) < 1e-12
        error('Dao ham gan bang 0 tai x = %.6g, khong the tiep tuc tiep tuyen.', x0);
    end

    x1 = x0 - fval / dfval;
    n = n + 1;

    if ~isfinite(x1)
        error('Phuong phap tiep tuyen phan ky tai lan lap thu %d.', n);
    end

    if abs(x1 - x0) < saiso
        return;
    end

    if n >= maxLap
        error('Phuong phap tiep tuyen khong hoi tu sau %d lan lap.', maxLap);
    end

    x0 = x1;
end
end