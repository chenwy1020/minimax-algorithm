
function [fu,dfu,sfu]=nonlinear_terms(u)
% 计算非线性项及其导数和反函数积分
% 输入：
%   u    - 当前解向量
% 输出：
%   fu   - 非线性项 f(x,u)
%   dfu  - 对u的导数 df/du
%   sfu  - f(x,u) 关于u的反函数积分

global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;  % pwr 在 initial.m 中设定

% 你可以根据需要切换不同的非线性形式：
% 1. 幂次型非线性（默认）

fu  = abs(u).^pwr;                 % fu = f(x,u) = u^pwr
dfu = pwr * abs(u).^(pwr-1);       % df/du = pwr*u^(pwr-1)
sfu = abs(u).^(pwr+1)/(pwr+1);     % ∫f(x,u)du = u^(pwr+1)/(pwr+1)

% 2. 其他非线性（如正弦型）可取消注释使用：
% fu  = u - sin(u);
% dfu = 1 - cos(u);
% sfu = 0.5*u.^2 + cos(u);
