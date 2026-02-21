clear all;clc;clf

h=6.6261*10.^-34;
c=2.9979*10.^8;
k=1.3807*10.^-23;
T=6077.772;
N=1;

f=@(lambda) (N) ./ (lambda.^5) ./ (exp((h*c) ./ (lambda * k * T)) - 1);

lambda=linspace(200*10.^-9,9200*10.^-9,501);

planck=(N) ./ (lambda.^5) ./ (exp((h*c) ./ (lambda * k * T)) - 1);

hold on
figure(1)
plot(lambda,planck,'ko','MarkerFaceColor','blue')

grid on

ax=gca;

ax.XAxisLocation='origin';
ax.YAxisLocation='origin';

set(gca,'FontSize',16)
grid on

xlabel('Lambda(m)')
ylabel('p(lambda)')
title('Planck Distribution Function')

figure(2)
plot(lambda,planck,'r-','LineWidth',2)

grid on

ax=gca;

ax.XAxisLocation='origin';
ax.YAxisLocation='origin';

set(gca,'FontSize',16)
grid on

xlabel('Lambda(m)')
ylabel('p(lambda)')
title('Planck Distribution Function')

Area = integral(f,lambda(1,1),lambda(1,501));
Lumeff = integral(f,lambda(1,12),lambda(1,29));

fprintf('Area under Planck Distribution Curve(Maximum Power) = %.3f \n',Area)
fprintf('Area under Planck Distribution Curve for visible range = %.3f \n',Lumeff)
