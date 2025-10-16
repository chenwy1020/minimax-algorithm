
function [i]=output_data(bank_u_t,bank_delta_u_t,bank_u_p)
% 输出数据函数：将所有解、拉普拉斯和节点解保存到mat文件
% 输入：
%   bank_u_t         - 已知解在三角形中心的插值（矩阵）
%   bank_delta_u_t   - 已知解的拉普拉斯函数在三角形中心的插值（矩阵）
%   bank_u_p         - 已知解在节点的值（矩阵）
% 输出：
%   i                - 状态标志，1为保存成功

global c a_t b p e t n_t n_p x_t y_t ar nth0 pwr;

i=0; % 初始化返回值
save  solution_t bank_u_t;           % 保存已知解的三角形中心的插值
save  delta_solution_t bank_delta_u_t; % 保存已知解的拉普拉斯函数的三角形中心的插值
save  solution_p bank_u_p;           % 保存已知解的节点的插值
i=1; % 保存成功
