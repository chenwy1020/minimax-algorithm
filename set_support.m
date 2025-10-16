
function  [w,delta_w,sol_old]=set_support(nth,MI,bank_u_t,bank_delta_u_t,bank_u_p)
% 设置支持函数，用于处理多解情况
% 输入：
%   nth             - 当前要求解的解编号
%   MI              - Morse指标（当前解的Morse指标）
%   bank_u_t        - 所有已保存的有三角形重心值的解（n_t×N）
%   bank_delta_u_t  - 所有已保存的三角形右端项（n_t×N）
%   bank_u_p        - 所有已保存的节点解（n_p×N）
% 输出：
%   w        - 选定支持解的三角形重心解（n_t×(MI-1)）
%   delta_w  - 选定支持解的三角形右端项（n_t×(MI-1)）
%   sol_old  - 选定支持解的节点解（n_p×(MI-1)）

% 默认支持解索引为1:(MI-1)
for i=1:MI-1
   sid(i)=i;
end


% 若当前解编号nth大于Morse指标，需手动指定支持解索引
if nth > MI
   while MI > 2
      sid=input('list [MI-1 solution numbers] for the support index. sid= '); % 由用户输入支持解编号
      %sid=[1 2 3];        % 也可直接指定支持解编号
      [~, c2]=size(sid); % 检查输入维度
      if abs(MI-1-c2) > 0.5
         disp('Input of the support index sid is wrong'); % 输入数量不符，报错
      else
         sid=sid;
         isok=input('Is sid correct? 1-yes, 0-no= '); % 确认输入
         if isok==1
            break;
         end
      end
   end %while
end %if

% 按照sid索引提取支持解、右端项和节点解
for i=1:MI-1
   w(:,i)=bank_u_t(:,sid(i));           % 支持解的三角形重心解
   delta_w(:,i)=bank_delta_u_t(:,sid(i)); % 支持解的三角形右端项
   sol_old(:,i)=bank_u_p(:,sid(i));       % 支持解的节点解
end
