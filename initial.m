function  [w,delta_w,u]=initial     %Set initial guess
% 该函数用于生成PDE求解的初始猜测，包括三角形重心上的初值w、右端项delta_w和节点解u。
% 输出：
%   w        - 三角形重心上的初始解（n_t×1）
%   delta_w  - 三角形重心上的右端项（n_t×1）
%   u        - 节点上的初始解（n_p×1）

global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;

c=1;                % PDE中拉普拉斯项系数，-1/c*Δu(x)+a_t(x)u(x)-f(x,u(x))=0
pwr=3;              % 非线性项幂次，f(x,u(x))=u(x)^pwr
a_t=zeros(n_t,1);   % 质量项系数，默认全为0
w=zeros(n_t,1);
delta_w=zeros(n_t,1);

% x_ctr=0.5;        % 区域中心x坐标（如哑铃型）
% y_ctr=0.5;        % 区域中心y坐标
% r_x=0.1;          % 区域x方向半径
% r_y=0.1;          % 区域y方向半径

% 按空间位置设定delta_w的符号，实现区域分块初值
for i=1:n_t
    % 以下为不同区域划分方式的示例（已注释）
    % dist=(((x_t(i)-x_ctr)/r_x)^2+((y_t(i)-y_ctr)/r_y)^2); % 椭圆区域
    % if dist <= 1.00001
    % if x_t(i) <= 0             % 东西分界 |
    % if y_t(i) <= 0             % 南北分界 -
    % if y_t(i) <= x_t(i)        % 西北-东南 /
    % if x_t(i)+y_t(i) <= 0      % 东北-西南 \
    % if (x_t(i) > 0 & y_t(i) > 0) | (x_t(i) < 0 & y_t(i) < 0)   % 对角线 +
    % 当前采用“X”型分区：
    if (y_t(i) <= x_t(i) && -y_t(i) <= x_t(i)) || (x_t(i) < y_t(i) && x_t(i) < -y_t(i))
        delta_w(i)=1; % 区域内赋值为1
    end
end

% 组装PDE并在节点上求解初始解u
u=assempde(b,p,e,t,1/c,a_t',-delta_w'); %Solve w_p from Delta_w_t at vertices

% 将节点解u插值到三角形重心，得到w
w=pdeintrp(p,t,u);                    %w_t solution at triangular points
w=w';

% 更新delta_w（如有质量项a_t）
delta_w=a_t.*w+delta_w;
