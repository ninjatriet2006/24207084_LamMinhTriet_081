function kq = DaoHamDuLieu(x, y, x0, ppIdx, ssIdx)
% Tinh gan dung dao ham bac 1 tu du lieu (x, y) theo bang he so Taylor (trang 42-44)
% ppIdx: 1 = Tien, 2 = Lui, 3 = Trung tam
% ssIdx: 1 = O(h), 2 = O(h^2)
if length(x) ~= length(y)
    error('Mang x va y phai co cung so phan tu.');
end
n = length(x);
if n < 2
    error('Can it nhat 2 diem du lieu.');
end

% Tim vi tri nut x0
idx = find(abs(x - x0) < 1e-9, 1);
if isempty(idx)
    error('Gia tri x = %.4g khong nam trong bang du lieu x.', x0);
end

% Tinh buoc h (kiem tra luoi cach deu)
hs = diff(x);
if any(abs(hs - hs(1)) > 1e-6 * max(1, abs(hs(1))))
    error('Du lieu x phai cach deu nhau de ap dung cong thuc Taylor.');
end
h = hs(1);

switch ppIdx
    case 1 % Xap xi tien
        if ssIdx == 1 % O(h)
            if idx + 1 > n
                error('Khong du diem ben phai tai x = %.4g cho Tien O(h).', x0);
            end
            kq = (-y(idx) + y(idx + 1)) / h;
        else % O(h^2)
            if idx + 2 > n
                error('Khong du diem ben phai tai x = %.4g cho Tien O(h^2).', x0);
            end
            kq = (-3*y(idx) + 4*y(idx + 1) - y(idx + 2)) / (2 * h);
        end

    case 2 % Xap xi lui
        if ssIdx == 1 % O(h)
            if idx - 1 < 1
                error('Khong du diem ben trai tai x = %.4g cho Lui O(h).', x0);
            end
            kq = (-y(idx - 1) + y(idx)) / h;
        else % O(h^2)
            if idx - 2 < 1
                error('Khong du diem ben trai tai x = %.4g cho Lui O(h^2).', x0);
            end
            kq = (y(idx - 2) - 4*y(idx - 1) + 3*y(idx)) / (2 * h);
        end

    case 3 % Xap xi trung tam (O(h^2), trang 42)
        if idx - 1 < 1 || idx + 1 > n
            error('Khong du diem 2 ben tai x = %.4g cho Trung tam.', x0);
        end
        kq = (-y(idx - 1) + y(idx + 1)) / (2 * h);

    otherwise
        error('Phuong phap dao ham khong hop le.');
end
end