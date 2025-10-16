
function [g_t,delta_g_t,g_p,g_norm,res,pu,delta_pu]=gradient(r,U,delta_U,n)
% 计算能量泛函的负梯度及相关量
% 输入：
%   r        权重系数向量（n × 1）
%   U        已知解的节点值（n_t × n）
%   delta_U  已知解的拉普拉斯节点值（n_t × n）
%   n        解的个数
% 输出：
%   g_t         负梯度函数在三角形中心的插值
%   delta_g_t   负梯度函数的拉普拉斯节点值
%   g_p         负梯度函数在节点上的值
%   g_norm      负梯度函数的范数
%   res         PDE 残差
%   pu          当前解的线性组合
%   delta_pu    当前解拉普拉斯的线性组合

global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;
% 全局参数说明：
%   c      - PDE扩散项系数
%   a_t    - PDE吸收项系数（在三角形中心）
%   pwr    - 非线性项的幂次 以上三个参数在决定了椭圆方程
%   b      - PDE Toolbox边界条件矩阵
%   p      - 网格节点坐标矩阵（2×n_p）
%   e      - 网格边界边矩阵
%   t      - 网格三角形单元矩阵
%   n_t    - 三角形单元总数
%   n_p    - 节点总数
%   x_t    - 每个三角形重心的x坐标
%   y_t    - 每个三角形重心的y坐标 以上参数有PDE Toolbox生成网格信息
%   ar     - 每个三角形的面积（用于积分加权）
%   nth0   - 已保存的解的最大编号

c1=1/c;           % 1/c 系数
a=a_t';           % 吸收系数
res=zeros(1,n_t); % PDE 残差初始化
pu=zeros(1,n_t);  % 当前解的线性组合
delta_pu=zeros(1,n_t); % 当前解拉普拉斯的线性组合
for i=1:n
  pu=pu+r(i)*U(:,i)';         % pu = ∑ r(i)*U(:,i)，当前解
  delta_pu=delta_pu+r(i)*delta_U(:,i)'; % delta_pu = ∑ r(i)*delta_U(:,i)
end


% 计算非线性项及其导数
[fu,dfu,sfu]=nonlinear_terms(pu);


% 计算 PDE 残差
res = c1*delta_pu - a_t'.*pu + fu;


% 组装并求解有限元系统，得到负梯度在节点上的值
g_p = assempde(b,p,e,t,c1,a,res);     % 负梯度在节点上的值
g_t = pdeintrp(p,t,g_p);                % 负梯度在三角形中心的插值

% 计算负梯度的范数
g_norm = res * (g_t .* ar)';
g_norm = sqrt(g_norm);                  % 取平方根
% 计算负梯度函数的拉普拉斯
delta_g_t = c * (a_t'.*g_t - res);
