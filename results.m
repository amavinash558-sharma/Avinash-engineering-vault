function results(nodes, path)

figure;
plot(nodes(:,2), nodes(:,3), 'ko', 'MarkerSize', 8);
hold on;

for i = 1:length(path)-1
    p1 = nodes(path(i),2:3);
    p2 = nodes(path(i+1),2:3);
    plot([p1(1) p2(1)], [p1(2) p2(2)], 'b-', 'LineWidth', 2);
end

title('Energy Optimal EV Route');
xlabel('X');
ylabel('Y');
grid on;
axis equal;

end
