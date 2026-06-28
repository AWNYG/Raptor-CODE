function rho = rsd_dist(k, c, delta)
%RSD_DIST 计算LT码鲁棒孤子分布各度值概率
% 输入：
%   k     - 原始分包(符号)总数，正整数
%   c     - 缩放常数，推荐0.01~0.1，缺省0.03
%   delta - 译码失败概率上限，缺省0.05
% 输出：
%   rho   - 长度k向量，rho(d)为度d的概率，d=1,2,...,k

%% 默认参数赋值
if nargin < 2
    c = 0.03;
end
if nargin < 3
    delta = 0.05;
end

%% 1. 计算鲁棒参数S
S = c * sqrt(k) * log(k / delta);
S = min(S, k); % S不能超过k

%% 2. 理想孤子分布 ISD
rho_ideal = zeros(1, k);
rho_ideal(1) = 1 / k;  % d=1
for d = 2 : k
    rho_ideal(d) = 1 / (d * (d - 1));
end

%% 3. 计算扰动项 tau(d)
tau = zeros(1, k);
for d = 1 : floor(k / S)
    tau(d) = S / (d * k);
end
tau(floor(k/S)+1) = S * log(S / delta) / k;

%% 4. 合并并归一化得到RSD概率
rho_unscaled = rho_ideal + tau;
C = sum(rho_unscaled); % 归一化系数
rho = rho_unscaled / C;

end