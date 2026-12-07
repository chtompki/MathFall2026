% MATLAB plotting scripts for Problem Set 5.
% Run this script from any directory; figures are written beside this file.
clear; close all; clc;
scriptDir = fileparts(mfilename('fullpath'));
figDir = fullfile(scriptDir, 'figures');
if ~exist(figDir, 'dir'), mkdir(figDir); end
sigma = 10; b = 8/3;
opts = odeset('RelTol',1e-10,'AbsTol',1e-12);

% Exercise 9.3.10: nearby initial conditions at the standard parameters.
t = linspace(0,45,9001);
[~,u1] = ode45(@(t,u) lorenz(t,u,sigma,28,b), t, [1;1;1], opts);
[~,u2] = ode45(@(t,u) lorenz(t,u,sigma,28,b), t, [1+1e-8;1;1], opts);
fig = figure('Color','w','Position',[100 100 900 500]);
plot(t,u1(:,1),'b-',t,u2(:,1),'r--','LineWidth',0.9);
xlabel('t'); ylabel('x(t)'); title('Lorenz trajectories from nearby initial states');
legend('(1,1,1)','(1+10^{-8},1,1)','Location','best'); grid on;
saveFig(fig,figDir,'lorenz_nearby_trajectories');

% Exercises 9.5.1 and 9.5.2.
lorenzCase(166.3,'lorenz_r166_3',sigma,b,opts,figDir);
lorenzCase(212,'lorenz_r212',sigma,b,opts,figDir);

% Exercise 9.5.3: a parameter sweep, retaining post-transient local maxima.
rVals = linspace(145.1,165.9,120);
Rplot = []; Xplot = [];
tSweep = linspace(0,100,10001);
for r = rVals
    [~,u] = ode45(@(t,u) lorenz(t,u,sigma,r,b),tSweep,[1;1;1],opts);
    x = u(:,1); keep = tSweep(:) > 45;
    xs = x(keep);
    % Keep local maxima to make the period structure visible.
    idx = find(xs(2:end-1)>xs(1:end-2) & xs(2:end-1)>=xs(3:end))+1;
    Rplot = [Rplot; r*ones(numel(idx),1)]; %#ok<AGROW>
    Xplot = [Xplot; xs(idx)]; %#ok<AGROW>
end
fig = figure('Color','w','Position',[100 100 950 520]);
plot(Rplot,Xplot,'.k','MarkerSize',3);
xlabel('r'); ylabel('local maxima of x');
title('Lorenz parameter sweep: 145 < r < 166'); grid on;
saveFig(fig,figDir,'lorenz_r_sweep');

% Exercise 10.1.2: cobweb illustration for x_{n+1}=x_n^3.
fig = figure('Color','w','Position',[100 100 900 420]);
for j=1:2
    subplot(1,2,j); hold on; axis equal; grid on;
    if j==1, x0=0.8; lim=1.1; else, x0=1.2; lim=1.8; end
    f=@(x) x.^3;
    xx=linspace(-lim,lim,500); plot(xx,f(xx),'b','LineWidth',1.3);
    plot([-lim lim],[-lim lim],'k--');
    x=x0;
    for n=1:12
        y=f(x); plot([x x],[x y],'r-'); plot([x y],[y y],'r-'); x=y;
        if abs(x)>lim, break; end
    end
    xlim([-lim lim]); ylim([-lim lim]); xlabel('x_n'); ylabel('x_{n+1}');
    title(sprintf('x_0 = %.1f',x0));
end
saveFig(fig,figDir,'cubic_iteration_cobweb');

% Exercise 10.1.11: cobwebs from 1.9 and 2.1 for 3x-x^3.
fig = figure('Color','w','Position',[100 100 900 420]);
f=@(x) 3*x-x.^3; xx=linspace(-2.2,2.2,700);
for j=1:2
    subplot(1,2,j); hold on; grid on; axis equal;
    plot(xx,f(xx),'b','LineWidth',1.3); plot([-2.2 2.2],[-2.2 2.2],'k--');
    if j==1, x0=1.9; else, x0=2.1; end
    x=x0;
    for n=1:12
        y=f(x); plot([x x],[x y],'r-'); plot([x y],[y y],'r-'); x=y;
        if abs(x)>2.2, break; end
    end
    xlim([-2.2 2.2]); ylim([-2.2 2.2]); xlabel('x_n'); ylabel('x_{n+1}');
    title(sprintf('x_0 = %.1f',x0));
end
saveFig(fig,figDir,'cubic_map_cobwebs');

% Exercise 10.3.6: fixed-point and period-two branches for x_{n+1}=rx_n-x_n^3.
r=linspace(-2.5,3,1000); fig=figure('Color','w','Position',[100 100 900 520]); hold on; grid on;
% Fixed point at zero: stable for -1<r<1.
plot(r(r>-1 & r<1),zeros(size(r(r>-1 & r<1))),'b-','LineWidth',2);
plot(r(r<=-1 | r>=1),zeros(size(r(r<=-1 | r>=1))),'b--','LineWidth',1.4);
rr=r(r>=1); q=sqrt(rr-1); st=rr<2;
plot(rr(st),q(st),'b-','LineWidth',2); plot(rr(st),-q(st),'b-','LineWidth',2);
plot(rr(~st),q(~st),'b--','LineWidth',1.4); plot(rr(~st),-q(~st),'b--','LineWidth',1.4);
% Antiphase 2-cycle; it exists for r>-1 and is unstable throughout.
rr=linspace(-0.999,3,700); q=sqrt(rr+1);
plot(rr,q,'r--','LineWidth',1.2); plot(rr,-q,'r--','LineWidth',1.2);
% Same-sign 2-cycles and their negative reflections for r>2.
rr=linspace(2,3,300); p=(sqrt(rr+2)+sqrt(rr-2))/2; q=(sqrt(rr+2)-sqrt(rr-2))/2;
st=rr<sqrt(5);
branches={p,q,-p,-q};
for k=1:numel(branches)
    branch=branches{k};
    plot(rr(st),branch(st),'m-','LineWidth',2);
    plot(rr(~st),branch(~st),'m--','LineWidth',1.2);
end
xlabel('r'); ylabel('state values'); title('Fixed points and period-two points');
legend('fixed point (stable)','fixed point (unstable)','Location','best');
saveFig(fig,figDir,'cubic_map_bifurcation');

fprintf('Saved figures to %s\n',figDir);

function du = lorenz(~,u,sigma,r,b)
du = [sigma*(u(2)-u(1)); r*u(1)-u(2)-u(1)*u(3); u(1)*u(2)-b*u(3)];
end
function lorenzCase(r,name,sigma,b,opts,figDir)
t=linspace(0,100,10001);
[~,u]=ode45(@(t,u) lorenz(t,u,sigma,r,b),t,[1;1;1],opts);
keep=t(:)>20; tt=t(keep); uu=u(keep,:);
fig=figure('Color','w','Position',[100 100 1050 700]);
subplot(3,1,1); plot(tt,uu(:,1),'b'); ylabel('x(t)'); grid on;
subplot(3,1,2); plot(tt,uu(:,2),'r'); ylabel('y(t)'); grid on;
subplot(3,1,3); plot(uu(:,1),uu(:,3),'k','LineWidth',0.6);
xlabel('x'); ylabel('z'); title(sprintf('x-z projection, r = %g',r)); grid on;
saveFig(fig,figDir,name);
end
function saveFig(fig,figDir,name)
exportgraphics(fig,fullfile(figDir,[name '.png']),'Resolution',200);
savefig(fig,fullfile(figDir,[name '.fig']));
end
