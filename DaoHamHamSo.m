function kq = DaoHamHamSo(fx, x0, h, ppIdx, ssIdx)
% Tinh gan dung dao ham bac 1 tu ham so fx va buoc h theo bang Taylor (trang 42-44)
% ppIdx: 1 = Tien, 2 = Lui, 3 = Trung tam
% ssIdx: 1 = O(h), 2 = O(h^2)
if h <= 0
    error('Buoc h phai lon hon 0.');
end

switch ppIdx
    case 1 % Xap xi tien
        if ssIdx == 1 % O(h)
            kq = (-fx(x0) + fx(x0 + h)) / h;
        else % O(h^2)
            kq = (-3*fx(x0) + 4*fx(x0 + h) - fx(x0 + 2*h)) / (2 * h);
        end

    case 2 % Xap xi lui
        if ssIdx == 1 % O(h)
            kq = (-fx(x0 - h) + fx(x0)) / h;
        else % O(h^2)
            kq = (fx(x0 - 2*h) - 4*fx(x0 - h) + 3*fx(x0)) / (2 * h);
        end

    case 3 % Xap xi trung tam (O(h^2), trang 42)
        kq = (-fx(x0 - h) + fx(x0 + h)) / (2 * h);

    otherwise
        error('Phuong phap dao ham khong hop le.');
end

if ~isfinite(kq)
    error('Ket qua dao ham khong xac dinh tai x = %.4g.', x0);
end
end