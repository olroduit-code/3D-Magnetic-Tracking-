close all;
clear;
clc;

%% Sensor Positions

Known = [24 21.5 5.5];
Unknown = [22.5 9 5.5];

%% Coil Locations (60 cm x 60 cm tracking volume)

CoilA = [0 0 0];
CoilB = [60 0 0];
CoilC = [0 60 0];
CoilD = [60 60 0];

%% Create Figure

figure('Color','w','Position',[100 100 1200 800])

hold on
grid on
axis equal

%% Tracking Volume

plot3([0 60 60 0 0],...
      [0 0 60 60 0],...
      [0 0 0 0 0],...
      'k-','LineWidth',2)

plot3([0 60 60 0 0],...
      [0 0 60 60 0],...
      [30 30 30 30 30],...
      'k--')

for k = [0 60]
    for j = [0 60]
        plot3([k k],[j j],[0 30],'k--')
    end
end

%% Coils

plot3(CoilA(1),CoilA(2),CoilA(3),...
    'o','MarkerSize',14,'LineWidth',2)

plot3(CoilB(1),CoilB(2),CoilB(3),...
    'o','MarkerSize',14,'LineWidth',2)

plot3(CoilC(1),CoilC(2),CoilC(3),...
    'o','MarkerSize',14,'LineWidth',2)

plot3(CoilD(1),CoilD(2),CoilD(3),...
    'o','MarkerSize',14,'LineWidth',2)

text(CoilA(1),CoilA(2),2,'Coil A')
text(CoilB(1),CoilB(2),2,'Coil B')
text(CoilC(1),CoilC(2),2,'Coil C')
text(CoilD(1),CoilD(2),2,'Coil D')

%% Known Position

plot3(Known(1),Known(2),Known(3),...
    'bo',...
    'MarkerFaceColor','b',...
    'MarkerSize',12)

text(Known(1)+1,...
     Known(2),...
     Known(3),...
     sprintf('Known (%.1f, %.1f, %.1f)',Known))

%% Unknown Position

plot3(Unknown(1),Unknown(2),Unknown(3),...
    'ro',...
    'MarkerFaceColor','r',...
    'MarkerSize',12)

text(Unknown(1)+1,...
     Unknown(2),...
     Unknown(3),...
     sprintf('Unknown (%.1f, %.1f, %.1f)',Unknown))

%% Connection Lines to Coils

coils = [CoilA; CoilB; CoilC; CoilD];

for i = 1:4

    plot3([coils(i,1) Known(1)],...
          [coils(i,2) Known(2)],...
          [coils(i,3) Known(3)],...
          '--','LineWidth',1)

    plot3([coils(i,1) Unknown(1)],...
          [coils(i,2) Unknown(2)],...
          [coils(i,3) Unknown(3)],...
          ':','LineWidth',1.5)

end

%% Labels

xlabel('X [cm]','FontSize',12)
ylabel('Y [cm]','FontSize',12)
zlabel('Z [cm]','FontSize',12)

title('Magnetic Tracking with 4 Coils','FontSize',16)

legend('Tracking Volume',...
       'Upper Volume',...
       'Coils',...
       'Known Position',...
       'Unknown Position',...
       'Location','best')

view(35,25)
rotate3d on