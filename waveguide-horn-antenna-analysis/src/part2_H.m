% --- H-düzlemi Ölçüm Verileri ---
thetaH = [0 5 10 15 20 25 30 35 40 45 50 55 60 65 70 75 80 85 90 95 100 105 110 115 120 125 130 135 140 145 150 155 160 165 170 175 180];
PH_dB  = [-30 -30.5 -33 -35.5 -41 -45 -47 -47.2 -48 -49 -50.0 -50.2 -50.5 -50.2 -50.3 -50 -50.5 -50.8 -49.0 -50.0 -50.5 -50.3 -50.8 -50.0 -51.0 -50.0 -50.0 -51.0 -50.0 -50.0 -51.0 -51.1 -51.1 -51.1 -50.9 -50.2 -51.0]; 

% 1. Adım: Normalizasyon (En yüksek değer olan -30 dB, 0 dB'e çekilir)
PHmax = max(PH_dB);
PH_norm = PH_dB - PHmax;

% 2. Adım: Simetrik Veri Oluşturma (-180 ile +180 derece arası)
% Antenin her iki tarafının da aynı olduğu varsayılır (fliplr ile aynalama)
theta_sym_H = [-fliplr(thetaH(2:end)), thetaH];
P_sym_H = [fliplr(PH_norm(2:end)), PH_norm];

figure('Color', 'w', 'Name', 'H-Plane Radiation Pattern');

% --- Rectangular Plot (Dikdörtgen Grafik) ---
subplot(1,2,1);
plot(theta_sym_H, P_sym_H, '-g', 'LineWidth', 2); 
grid on;
xlabel('Angle (Degrees)'); 
ylabel('Normalized Power (dB)');
title('H-Plane Rectangular Pattern (Corrected)');
xlim([-180 180]); % Tam aralık (simetrik)
ylim([-25 0]);    % Önceki grafiğinle aynı dinamik aralık
xticks(-180:60:180);

% --- Polar Plot (Polar Grafik) ---
subplot(1,2,2);
% Tutarlılık için polar grafikte de normalize edilmiş veriyi kullanıyoruz
polarplot(deg2rad(theta_sym_H), P_sym_H, '-m', 'LineWidth', 1.5);
title('H-Plane Polar Pattern (Normalized)');
ax = gca;
ax.RLim = [-25 0]; % Rectangular grafik ile aynı dB sınırları