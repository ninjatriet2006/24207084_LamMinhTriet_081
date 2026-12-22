function VeDoThiHoiQuy(x, y, fn, tenPP, ptStr, xDD, yDD)
% Ve do thi duong cong hoi quy va du lieu thuc
xMin = min(x);
xMax = max(x);
if ~isnan(xDD)
    xMin = min(xMin, xDD);
    xMax = max(xMax, xDD);
end
if xMin <= 0 && (contains(tenPP, 'a*x^b') || contains(tenPP, 'Logarit'))
    xMin = min(x(x > 0));
end

xPlot = linspace(xMin, xMax, 300);
yPlot = arrayfun(fn, xPlot);

fig = figure('Name', ['Do thi ' tenPP], 'NumberTitle', 'off');
ax  = axes(fig);
plot(ax, xPlot, yPlot, 'b-', 'LineWidth', 1.8);
hold(ax, 'on');
plot(ax, x, y, 'ro', 'MarkerSize', 7, 'MarkerFaceColor', 'r');
if ~isnan(xDD) && ~isnan(yDD)
    plot(ax, xDD, yDD, 'gs', 'MarkerSize', 9, 'MarkerFaceColor', 'g');
    legend(ax, ptStr, 'Dữ liệu thực', ...
        sprintf('Dự đoán (%.3g, %.4f)', xDD, yDD), 'Location', 'best');
else
    legend(ax, ptStr, 'Dữ liệu thực', 'Location', 'best');
end
grid(ax, 'on');
xlabel(ax, 'x');
ylabel(ax, 'y');
title(ax, ['Đồ thị ' tenPP ' và dữ liệu thực']);
hold(ax, 'off');
end