% E-düzlemi ölçüm verileri
thetaE = [0 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 175 180];
PE_dB  = [-31.1 -31.8 -34 -37.5 -42.8 -44 -44 -45 -49 -49.5 -49.5 -48.5 -49.8 -49.8 -49.8 -50 -50.8 -50.9 -50.1 -50 -50.5 -50.9 -50.3 -50 -50 -45.5 -50.9 -50 -50.2 -50 -49.9 -50.1 -50.5 -50 -49.9 -49.9 -50]; 

% 1. Adım: Normalizasyon (En yüksek değer 0 dB olsun)
PE_norm = PE_dB - max(PE_dB); 

% 2. Adım: Simetrik Veri Oluşturma (-180 ile +180 arası)
% Sol taraf (-180'den 0'a), sağ tarafın aynalanmış halidir
theta_sym = [-fliplr(thetaE(2:end)), thetaE];
P_sym = [fliplr(PE_norm(2:end)), PE_norm];

figure('Color', 'w');

% --- Rectangular Plot ---
subplot(1,2,1);
plot(theta_sym, P_sym, '-b', 'LineWidth', 2); 
grid on;
xlabel('Angle (Degrees)'); 
ylabel('Normalized Power (dB)');
title('E-Plane Rectangular Pattern (Corrected)');
xlim([-180 180]); % Tam aralık
ylim([-25 0]);    % Eğer tüm detayları görmek istersen bunu [-50 0] yapabilirsin
xticks(-180:60:180);

% --- Polar Plot ---
subplot(1,2,2);
% Polar grafikte de normalize edilmiş veriyi kullanmak tutarlılık sağlar
polarplot(deg2rad(theta_sym), P_sym, '-r', 'LineWidth', 1.5);
title('E-Plane Polar Pattern (Normalized)');
ax = gca;
ax.RLim = [-25 0]; % Rectangular grafik ile aynı dinamik aralık