function [p, e, t, n_t, n_p, x_t, y_t, area] = mesh_refine(g)
% 网格细化函数：根据用户输入对全局、子域或选定区域进行网格细化，并输出相关网格信息
% 输入：
%   g    - 几何区域描述
% 输出：
%   p    - 节点坐标矩阵
%   e    - 边界边矩阵
%   t    - 三角形单元矩阵
%   n_t  - 三角形单元总数
%   n_p  - 节点总数
%   x_t  - 每个三角形重心的x坐标
%   y_t  - 每个三角形重心的y坐标
%   area - 每个三角形的面积

[p, e, t] = initmesh(g); % 生成初始网格

%-----------------全局细化-----------------
input_ans = input('Need a Global Refinement? 1-yes,0-no=');

while input_ans == 1
    [p, e, t] = refinemesh(g, p, e, t); % 对整个网格进行一次细化
    input_ans = input('Need Another Global Refinement? 1-yes,0-no=');
    if input_ans == 0
        break;
    end
end %while

%-----------------子域细化-----------------
input_ans = input('Need Subdomain Refinement? 1-yes,0-no=');

while input_ans == 1
    it = input('Input the subdomain number it='); % 选择子域编号
    [p, e, t] = refinemesh(g, p, e, t, it); % 对指定子域细化

    input_ans = input('Need another subdomain Refinement? 1-yes,0-no=');

    if input_ans == 0
        break;
    end
end %while

n_t = size(t, 2); % n_t=三角形单元总数
n_p = size(p, 2); % n_p=节点总数

% 计算每个三角形的重心坐标
x_t = (p(1, t(1, :)) + p(1, t(2, :)) + p(1, t(3, :))) / 3.;
y_t = (p(2, t(1, :)) + p(2, t(2, :)) + p(2, t(3, :))) / 3.;

%-----------------选定椭圆区域细化-----------------
input_ans = input('Need a Selective Refinement? 1-yes,0-no=');

while input_ans == 1
    disp('Input the center (x_c y_c) and axes (r_x r_y) of the refining ellipse');
    x_c = input('x_c='); % 椭圆中心x
    y_c = input('y_c='); % 椭圆中心y
    r_x = input('r_x='); % 椭圆长轴
    r_y = input('r_y='); % 椭圆短轴

    j = 1;
    id = []; % 存储需要细化的三角形编号

    for i = 1:n_p
        dist = (((x_t(i) - x_c) / r_x) ^ 2 + ((y_t(i) - y_c) / r_y) ^ 2);

        if dist <= 1.00001
            id(j) = i; % 标记在椭圆内的三角形
            j = j + 1;
        end

    end

    [p, e, t] = refinemesh(g, p, e, t, id'); % 对选定区域细化

    n_t = size(t, 2); % 更新三角形单元总数
    n_p = size(p, 2); % 更新节点总数

    % 重新计算重心坐标
    x_t = (p(1, t(1, :)) + p(1, t(2, :)) + p(1, t(3, :))) / 3.;
    y_t = (p(2, t(1, :)) + p(2, t(2, :)) + p(2, t(3, :))) / 3.;

    input_ans = input('Need Another Selective Refinement? 1-yes,0-no=');

    if input_ans == 0
        break;
    end

end %while

%*************************************************************

[area, ~,  ~, ~] = pdetrg(p, t); % 计算每个三角形的面积

%-----------------可视化网格-----------------
input_ans = input('Want to plot the mesh? 1-yes,0-no=');

if input_ans == 1
    pdemesh(p, e, t); % 绘制当前网格
end
