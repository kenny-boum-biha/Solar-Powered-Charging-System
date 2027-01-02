function T = thermal_results(out)
% THERMAL_RESULTS  Average losses and final temperatures for Thermal_Full_System.
%
%   1. Run Thermal_Full_System.slx (params.m and solar_charge_controller.m in the same folder).
%   2. T = thermal_results(out)        if the run returned "out"
%      T = thermal_results(simlog)     if "simlog" is in the workspace
%
% The 0.4 s run is far too short for the heatsinks to warm up, so the
% temperatures it plots are NOT final. This function averages the losses over
% the last 20 ms and solves the heat path for the final temperatures.
% Keep the numbers below equal to the ones typed in the blocks.

Tambient = 50;          % degC (requirement EN-1). Try 70 for a sealed box.
window   = 20e-3;       % s, averaging window = 1000 switching periods

% name, subsystem, device, [R_JC R_CA] K/W, on a heatsink?, limit degC
dev = { 'Boost Q1 IRFP4568',   'Boost_Converter', 'MOSFET', [0.29  1.00], true
        'Boost D1 STPS80150CW','Boost_Converter', 'Diode',  [0.50  1.00], true
        'Buck Q1 IRF540N',     'Buck_Converter',  'MOSFET', [1.15 60.85], false
        'Buck D1 STPS5H100SF', 'Buck_Converter',  'Diode',  [2.10 97.90], false };
target = 125;           % degC, design target (all four parts are rated 175 degC)

if isa(out, 'Simulink.SimulationOutput'), log = out.simlog; else, log = out; end

n = size(dev, 1);
Pcond = zeros(n,1); Psw = zeros(n,1); Tsink = nan(n,1); Tj = zeros(n,1);
for k = 1:n
    sub  = findNode(log, dev{k,2});
    assert(~isempty(sub), 'Subsystem %s is not in the log.', dev{k,2});
    node = findNode(sub, dev{k,3});
    assert(~isempty(node), '%s has no logged %s. Turn on "Log simulation data" in the block.', dev{k,2}, dev{k,3});

    % The MOSFET block logs its losses in sub-parts (ideal_switch and diode),
    % so add up every power_dissipated found inside the block.
    vars = findVars(node, 'power_dissipated');
    if isempty(vars), showTree(node, dev{k,3}, 0); end
    assert(~isempty(vars), '%s %s: no power_dissipated in the log. Its contents are listed above.', dev{k,2}, dev{k,3});
    for j = 1:numel(vars)
        [t, p]   = readSeries(vars{j}, 'W');
        Pcond(k) = Pcond(k) + lastAverage(t, p, window);
    end
    if strcmp(dev{k,3}, 'MOSFET')
        vars = findVars(node, 'accumulatedSwitchingLosses');
        if isempty(vars), showTree(node, dev{k,3}, 0); end
        assert(~isempty(vars), '%s MOSFET: no accumulatedSwitchingLosses in the log. Its contents are listed above.', dev{k,2});
        for j = 1:numel(vars)
            [t, e] = readSeries(vars{j}, 'J');
            i      = find(t >= t(end) - window, 1);
            Psw(k) = Psw(k) + (e(end) - e(i)) / (t(end) - t(i));
        end
    end

    P = Pcond(k) + Psw(k);
    rise = 0;
    if dev{k,5}
        rise     = heatsinkRise(P);
        Tsink(k) = Tambient + rise;
    end
    Tj(k) = Tambient + rise + P*sum(dev{k,4});
end

status = repmat({'OK'}, n, 1);
status(Tj > target) = {'OVER TARGET'};
status(Tj > 175)    = {'OVER RATING'};
T = table(dev(:,1), Pcond, Psw, Pcond+Psw, Tsink, Tj, status, 'VariableNames', ...
    {'Part','Conduction_W','Switching_W','Total_W','Heatsink_C','Junction_C','Status'});
fprintf('Final temperatures at %g degC ambient\n', Tambient); disp(T)
end

% ------------------------------------------------------------------------
function dT = heatsinkRise(P)
% Boyd 529701B02500G, same equations as the Heatsink block (8 fins,
% 25.4 x 42.2 x 1.5 mm): 12 W at 70 K rise, the supplier's rating.
H = 25.4e-3; d = 42.2e-3; th = 1.5e-3; N = 8; k = 237;
kf = 25e-3; nu = 1.51e-5; al = 2.07e-5; be = 3.3e-3;
A  = (2*H*(d+th) + d*th)*N;
Ra = @(x) 9.81*be/(nu*al)*H^3*x;
h  = @(x) kf/H*(0.825 + 0.387*Ra(x).^(1/6)/(1+(0.492/(nu/al))^(9/16))^(8/27)).^2;
m  = @(x) sqrt(2*h(x)/(k*th))*H;
Q  = @(x) h(x).*A.*tanh(m(x))./m(x).*x;
dT = fzero(@(x) Q(x) - P, [1e-3 500]);
end

function a = lastAverage(t, x, window)
i = t >= t(end) - window;
a = trapz(t(i), x(i)) / (t(end) - t(find(i,1)));
end

function [t, v] = readSeries(var, unit)
s = var.series;
t = s.time; t = t(:); v = s.values(unit); v = v(:);
end

function vars = findVars(node, name)
% The variable itself if this node has it, otherwise all copies below it.
vars = {}; ids = kids(node);
if any(strcmp(ids, name)), vars = {child(node, name)}; return, end
for k = 1:numel(ids)
    if any(strcmp(ids{k}, {'series','time','values'})), continue, end
    vars = [vars, findVars(child(node, ids{k}), name)]; %#ok<AGROW>
end
end

function showTree(node, label, depth)
fprintf('%s%s\n', repmat(' ', 1, 3*depth), label);
ids = kids(node);
for k = 1:numel(ids)
    if any(strcmp(ids{k}, {'series','time','values'})), continue, end
    showTree(child(node, ids{k}), ids{k}, depth + 1);
end
end

function c = child(node, name)
if isa(node, 'simscape.logging.Node'), c = node.child(name); else, c = node.(name); end
end

function ids = kids(node)
if isa(node, 'simscape.logging.Node'), ids = cellstr(node.childIds); elseif isstruct(node), ids = fieldnames(node); else, ids = {}; end
end

function f = findNode(node, prefix)
% Depth-first search for the first node whose name starts with prefix.
f = []; ids = kids(node);
for k = 1:numel(ids)
    if strncmp(ids{k}, prefix, numel(prefix)), f = child(node, ids{k}); return, end
end
for k = 1:numel(ids)
    if any(strcmp(ids{k}, {'series','time','values'})), continue, end
    f = findNode(child(node, ids{k}), prefix);
    if ~isempty(f), return, end
end
end
