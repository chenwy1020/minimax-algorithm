
function [J0,g_norm,sol,delta_sol,saddle,u_max]=minimax(n,u,delta_u,solution)
% Minimax 方法主程序，用于求解非线性椭圆型PDE的鞍点解
% 输入：
%   n         当前分支索引（Minimax Index）
%   u         各分支的解（n_t×n）
%   delta_u   各分支的拉普拉斯（n_t×n）
%   solution  各分支在节点上的解（n_p×n）
% 输出：
%   J0        最终能量泛函值
%   g_norm    最终梯度范数
%   sol       优化后的 u
%   delta_sol 优化后的 delta_u
%   saddle    优化后的节点解
%   u_max     解的最大值

global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;


% 1. 读取算法参数
epsilon=input('Starting Minimax Method. Input its accuracy = '); % 收敛精度
% s_max=input('Input maximum stepsize s_max=');
s_max=0.01; % 初始步长
it_max=input('Input Maximum Iteration Number it_max='); % 最大迭代次数


% 2. 判断是否为齐次非线性项（仅在第一个分支时询问）
if n==1    %MI=1
    hom=input('Is the nonlinear term homogeneous? 1-yes,0-no=');
end


disp('     It_m     g_norm    err_max   ener gy    u_max at       (x,y)           s'); % 打印迭代头


r=zeros(n,1); % 初始化权重系数


% 3. 计算初始权重和能量
if (n==1 && hom==1)
    % 对于齐次非线性项，直接解析计算最优权重
    top=ar*((-1/c*delta_u(:,n)+a_t.*u(:,n)).*u(:,n))*0.5;
    bot=ar*u(:,n).^(pwr+1)/(pwr+1);
    r(n)=(top/bot)^(1/(pwr-1));
    r0=r;
    J0=r(n)^2*top-r(n)^(pwr+1)*bot;
else
    % 对于非齐次项，使用数值优化方法
    r(n)=1.0;
    r(n)=fminsearch('energy',r(n),[],u(:,n),delta_u(:,n),1);
    %*************************************************************
    options=optimset('GradObj','on','Display','off','TolX',1e-6);
    [r0,J0]=fminunc('energy',r,options,u,delta_u,n);
    %**************************************************************
    %[r0,J0]=fminsearch('energy',r,[],u,delta_u,n);
    J0=-J0;
end


% 4. 计算初始梯度、残差等
[g_t,delta_g_t,g_p,g_norm,res,pu,delta_pu]=gradient(r0,u,delta_u,n);
% pu=p(u) 峰值选择, res=PDE残差, g_t,g_p=能量的负梯度

J=J0;         % 当前能量
it_n=1;       % 迭代计数
w=u;          % 试探解
delta_w=delta_u;


% 5. 主迭代循环
while g_norm>epsilon
    s=s_max;
    % Armijo 步长搜索，确保能量下降
    while J-J0>= -0.5*r(n)*s*g_norm^2     % Armijo 条件
        w(:,n)=u(:,n)+s*g_t';              % 沿负梯度方向试探更新
        delta_w(:,n)=delta_u(:,n)+s*delta_g_t';

        if (n==1 && hom==1)
            % 同质非线性项，解析更新权重和能量
            top=ar*((-1/c*delta_w(:,n)+a_t.*w(:,n)).*w(:,n))*0.5;
            bot=ar*w(:,n).^(pwr+1)/(pwr+1);
            r(n)=(top/bot)^(1/(pwr-1));
            J=(r(n)^2*top-r(n)^(pwr+1)*bot);
            
        else
            % 数值优化更新权重和能量
            options=optimset('GradObj','on','Display','off','TolX',1e-6);
            [r,J]=fminunc('energy',r0,options,w,delta_w,n);
            J=-J;
        end

        s=s/2.0; % 步长减半
        if (s <= 0.00001 && J < J0)           % 步长过小时放宽条件
            break;
        end
    end
    
    % 6. 更新解和能量
    u(:,n)=w(:,n);
    delta_u(:,n)=delta_w(:,n);
    solution(:,n)=solution(:,n)+2*s*g_p; % 修正下降方向（如需反号见前述建议）
    J0=J;
    r0=r;
    [g_t,delta_g_t,g_p,g_norm,res,pu,delta_pu]=gradient(r0,u,delta_u,n);
    err_max=max(abs(res));
    [u_max, II]=max(abs(pu));
    disp([it_n g_norm err_max J0 u_max x_t(II) y_t(II) s]);

    % 7. 可视化当前解
    pu_p = solution*r0;
    u_max=max(pu_p);
    u_min=min(pu_p);
    set(gca,'ZLim',[u_min u_max]);
    pdeplot(p,[],t,'XYData',pu_p,'ZData',pu_p,'ColorBar','off'); drawnow;
    it_n=it_n+1;

    % 8. 迭代控制
    if it_n-1 > it_max
        input_ans=input('It_n > It_max, want more Minimax iteration? 1-yes, 0-no=');
        if input_ans==1
            it_max=it_max+input('Input the number of MORE Minimax iterations=');
        else
            break;
        end
    end
    s_max=3*s; % 步长自适应放大
end



% 9. 最终解的线性组合
sol = u*r0;
delta_sol = delta_u*r0;
saddle = solution*r0;
