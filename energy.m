
function  [s,ds]=energy(tt,U,delta_U,n)
% 计算能量泛函及其梯度（用于最小化问题）
% 输入：
%   tt        权重系数向量（n×1）
%   U         所有已知解的三角形中心节点信息（n_t×n）
%   delta_U   所有已知解的拉普拉斯函数的三角形中心节点的信息（n_t×n）
%   n         已知解的个数
% 输出：
%   s         能量泛函值
%   ds        能量对每个已知解的权重的导数
%
% 数学意义：
% s = ∫ [1/(2c) * delta_u * u - 1/2 * a_t(x) * u^2 + S_f(u)] dx
% 其中 S_f(u) 是非线性项的反函数积分
%
% 注意：为便于最小化，能量取了负号


global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;


% 组合各分支的解和拉普拉斯，得到当前权重下的整体解


u = U*tt;           % 当前解的线性组合
delta_u = delta_U*tt; % 当前权重下的拉普拉斯


% 计算非线性项及其导数和反函数积分
[fu,dfu,sfu]=nonlinear_terms(u);


% 计算负能量泛函值
% s = ∫ [1/(2c) * delta_u * u - 1/2 * a_t(x) * u^2 + S_f(u)] dx
s = ar*((1/c*delta_u - a_t.*u).*u/2 + sfu);

% 计算能量对每个分支权重的导数
for i=1:n
    % ds(i) = ∫ [1/c*delta_u - a_t*u + f(u)] * U(:,i) dx
    ds(i) = ar*((1/c*delta_u - a_t.*u + fu).*U(:,i)); % For minimization
end
