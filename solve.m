
% 主求解流程脚本：用于交互式求解非线性椭圆型PDE的多解问题
% 方程形式：c*Δu - a(x)u + f(u) = 0，零Dirichlet或Neumann边界条件
% 支持多解、初始猜测、Minimax与Newton方法、可视化与结果保存

global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;


% 1. 选择要求解的编号和Morse指标
nth=input('Input nth Number of the Solution You Want to Find, nth=');
MI=input('Input Morse Index of the Solution You Want to Find, MI=');
if (MI>1 && nth <= nth0)
    disp('The value of nth is wrong, it will destroy the data saved before');
    nth=input('Re-input the value of nth= ');
    MI=input('Re-input the value of MI=');
end %if


% 2. 初始化解、拉普拉斯和节点解矩阵
u=zeros(n_t,MI);
delta_u=zeros(n_t,MI);
solution=zeros(n_p,MI);

% 若为Morse指标大于1，则加载前面保存的解
if MI>1
    [w,delta_w,sol_old]=set_support(nth,MI,bank_u_t,bank_delta_u_t,bank_u_p);
    for i=1:MI-1
        u(:,i)=w(:,i);
        delta_u(:,i)=delta_w(:,i);
        solution(:,i)=sol_old(:,i);
    end
end


% 3. 生成当前解的初始猜测
[u(:,MI),delta_u(:,MI),solution(:,MI)]=initial;


% 4. 可视化初始猜测
input_ans=1;%input('Plot the Initial Guess? 1-yes,0-no=');
if input_ans==1
    pdeplot(p,e,t,'XYData',solution(:,MI),'ZData',solution(:,MI),'ColorBar','off');
end


% 5. 选择并执行Minimax方法
input_ans=1;%input('Using Minimax Method? 1-yes,0-no=');
if input_ans==1
    [J0,g_norm,u(:,MI),delta_u(:,MI),solution(:,MI),u_max]=minimax(MI,u,delta_u,solution);
end


% 6. 选择并执行Newton方法
input_num=input('Using Newton Method? 1-yes,0-no=');
if input_num==1
    [J0,g_norm,u(:,MI),delta_u(:,MI),solution(:,MI),u_max]=newton(u(:,MI),delta_u(:,MI),solution(:,MI));
end


% 7. 保存当前解到全局解库
bank_u_t(:,nth)=u(:,MI);
bank_delta_u_t(:,nth)=delta_u(:,MI);
bank_u_p(:,nth)=solution(:,MI);


% 8. 可视化最终解，支持稀疏网格和多种显示方式
input_num=input('Plot the Solution? 1-yes,0-no=');
if input_num==1
    resp=input('Generate a spars mesh for graphing? 1-yes,0-no=');
    if resp==1
        [p0,e0,t0]=initmesh(g); % 重新生成稀疏网格
        [p0,e0,t0]=refinemesh(g,p0,e0,t0);
        pdemesh(p0,e0,t0);
        input_num=input('Need Another Global Refinement? 1-yes,0-no=');
        if input_num==1
            [p0,e0,t0]=refinemesh(g,p0,e0,t0);
        end
        n_p0=size(p0,2);
        for i=1:n_p0
            for j=1:n_p0
                err=sqrt((p0(1,i)-p(1,j))^2+(p0(2,i)-p(2,j))^2);
                if err <=0.00001
                    solu(i)=solution(j,MI);
                end
            end
        end
        %     pdemesh(p0,e0,t0,solu);
        %     pdecont(p0,t0,solu,50);
        pdeplot(p0,[],t0,'XYData',solu,'ColorBar','off','Levels',50);
        hold on;
        pdemesh(p0,e0,t0,solu-1.5*u_max);
    else
        %   pdemesh(p,e,t,solu);
        %     pdecont(p,t,solution(:,MI),50);
        pdeplot(p,[],t,'XYData',solution(:,MI),'ColorBar','off','Levels',50);
        hold on;
        pdemesh(p,e,t,solution(:,MI)-1.5*u_max);
    end
end


% 9. 交互式保存结果
input_ans=input('Is the Solution Correct? 1-yes (save), 0-no (no save)= ');
if input_ans==1
    nth0=nth;
    save  solution_t bank_u_t;
    save  delta_solution_t bank_delta_u_t;
    save  solution_p bank_u_p;
end
