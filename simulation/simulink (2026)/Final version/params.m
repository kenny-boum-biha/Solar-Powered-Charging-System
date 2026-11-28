% PARAMS -- workspace variables used by Full_System.slx.
% Runs automatically before each simulation (InitFcn callback).

Ts = 1e-7;                        % Simulation / PWM time step, s.
                                  % PWM duty resolution = Ts / 20 us = 0.5 %.
                                  % If you change Ts, also change
                                  % Model Settings > Solver > Fixed-step size.

filt.tau = 5e-5;                  % Measurement low-pass time constant, s (3.2 kHz).
filt.a   = exp(-Ts/filt.tau);     % Filter coefficient used by the Discrete Transfer Fcn blocks.

% Expected maximum power point at 25 degC (from the PV block's I-V plot)
pv.G  = [400     600     800     1000];   % Irradiance, W/m^2
pv.Vm = [23.300  23.603  23.900  23.980]; % Voltage at maximum power, V
pv.Im = [6.647   10.002   13.305   16.691];  % Current at maximum power, A
pv.Pm = [154.87  236.07  318.01  400.25]; % Maximum power, W

bat.AH = 1e-2;   % Shrunk from 50 Ah: 1 s of simulation = 50/0.01/3600 = 1.39 h real