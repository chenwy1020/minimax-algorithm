
global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr; % 全局变量声明


%*******************设置计算区域的几何形状***********************
% 推荐用 PDE 工具箱命令行或 GUI 设置几何：
% 1) pdecirc(0,0,1); 2) pdecirc(0,0,0.7); 3) Subtract circles
% 4) 点击 'Partial Omega' 5) 点击 'Boundary' 并导出几何;
% 导出边界条件到矩阵 b


%*********************可选的几何体示例（取消注释以使用）***********


%pdecirc(0,0,1); % 单圆盘
pdecirc(0,0,1), pdecirc(0,0,0.7); % 环形区域（外圆-内圆）
%gd = [1 0 0 1; 1 0 0 0.4]'; ns = char('C1','C2')'; sf = 'C1-C2';    g = decsg(gd, sf, ns);  %生成环形区域的几何对象
%pdecirc(2,0,1), pdecirc(-1,0,0.5), pderect([-0.55 1.03 -0.2 0.2]); % 哑铃形
%pdetool('changemode',0); % 切换PDE工具箱模式
%pdetool('removeb',[1,2,3,5,6,8,13,16]); % 移除部分边界
%pdecirc(2,0,1), pdecirc(-1,0,0.5), pdepoly([-0.55 0.25 1.03 1.03 -0.25 -0.55],[0.2 0.19 0.2 -0.2 -0.19 -0.2]); % 复杂哑铃
%pdeellip(2,0,.5,1,0),pdeellip(2,0,.1,.5,0),pdecirc(-1,0,0.5),pderect([-0.54,1.51,-0.2,0.2]);% 椭圆+圆+矩形组合
%pdepoly([-1 0 0 1 1 -1],[0 0 1 1 -1 -1]);                  % L型区域
%pdepoly([0 -0.5 0.5],[0.866025403 0 0]);     % 单位三角形
%pderect([-.5 .5 -.5 .5]); % 单位正方形


disp('Is the geometry correctly set? If no, please modify. If yes, press any key.'); % 检查几何设置
pause;


% 网格生成与细化
[p,e,t,n_t,n_p,x_t,y_t,ar]=mesh_refine(g);


disp('Is the mesh O.K.? If no, please refine. If yes, press any key.'); % 检查网格质量
pause;

