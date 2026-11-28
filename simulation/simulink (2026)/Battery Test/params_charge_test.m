% PARAMS_CHARGE_TEST -- workspace variables for Battery_Charging_Test.slx
% (averaged converters + shrunk battery, full 0 -> 100 % charge).
% Runs automatically before each simulation (MATLAB Function InitFcn).
% Kept separate from params.m so Full_System.slx keeps Ts = 1e-7.

Ts = 1e-5;                        % Time step, s (= controller rate, 10 us).
                                  % Must equal Model Settings > Solver > Fixed-step size.

filt.tau = 5e-5;                  % Measurement low-pass time constant, s.
filt.a   = exp(-Ts/filt.tau);     % Filter coefficient (Discrete Transfer Fcn blocks).

% Expected maximum power point of the BougeRV 200 W panel at 25 C.
pv.G  = [400     600     800     1000  ];   % Irradiance, W/m^2.
pv.Vm = [23.300  23.603  23.900  23.980];   % Voltage at max power, V.
pv.Im = [3.323   5.001   6.653   8.346 ];   % Current at max power, A.
pv.Pm = [77.437  118.03  159.00  200.13];   % Max power, W.

% Shrunk battery: same voltage curve as the 50 Ah pack, smaller capacity,
% so the full charge takes seconds instead of hours.
bat.AH = 1e-2;                    % Ah. Real time = sim time x 50/bat.AH/3600 (1.39 h per s).
