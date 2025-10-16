********************************************************************************

The numerical algorithm and codes in this package are developed by Dr. J. Zhou's
research group at Texas A&M University, College Station, Texas, U.S.A. 
Since this project is supported in part by NSF Grant DMS-0311905, you are 
permitted to copy and use this package for educational or research purpose 
under a proper endorsement or acknowledgement to this intellectural property. 
However any use of this package for commercial purpose is not permitted.
Send your questions to jzhou@math.tamu.edu
reference:Convergence Results of a Local Minimax Method for Finding Multiple Critical Points
********************************************************************************

This Matlab code solves the semilinear elliptic equation of the form

  $-1/c*\Delta u(x)+a_t(x)*u(x)-f(x,u(x))=0$ for $x\in\Omega\subset R^2$
  with zero Dirichlet B.C. (Actually it can handle various B.C.)

The main Matlab file is: solve.m

Subroutines called are: 
    
    nonlinear_terms.m---defines nonlinear terms of the problem.

    set_gb_mesh.m-------defines the domain and its FEM mesh.

    initial.m-----------defines an initial guess.

****The above three subroutines need to be modified for solving a problem*****

    energy.m------------defines the energy function.

    gradient.m----------finds the gradient of the energy function.

    input.m-------------inputs previously found solutions for the support.

    mesh_refine.m-------refines the mesh as you want.

    minimax.m-----------applies the minimax method.

    newton.m------------applies Newton's method to speedup convergence.

    newton_direction.m--finds the newton direction.

    output_data.m-------outputs solution data.

    set_support.m-------sets up the support.

...............................................................................
Steps to run the code:

Open a Matlab window and select the working directory where the package is in. 

(1) Select or modify the nonlinear term in nonlinear_terms.m

(2) Select or modify the geometry of the domain in set_gb_mesh.m

(3) Select or modify an initial guess in initial.m

(4) In the Command Subwindow of the Matlab Window, 
   Type `set_gb_mesh` <-| 
   Matlab will pop up a PDE Toolbox window. In the window, 
   Click `\partial\Omega', Select `Boundary' and then `Export ....`
   The zero Dirichlet B.C is the default. Do nothing. Otherwise click
   `boundary` and `specify boundary condition` and then `Export....`
   Back to the Command Subwindow, make your selections about the mesh you want.

(5) Type `solve` <-|                         
   then follow the interactive process, make your selections.
........................
   (Do (1)-(5) only once for solving a problem for a solution and 
   repeat (6),(7) for each additional solution)

6) Select or modify an initial guess in initial.m

7) Type `solve` <-|
........................

**********************************************************************
An Example to Find 7 Solutions
**********************************************************************
(1) Select the nonlinear terms as in nonlinear.m

(2) Select the square pderect([-.5 .5 -.5 .5]); as in set_gb_mesh.m

(3) Select the initial guess as in initial.m without using L19-L27 


                             < M A T L A B >
                  Copyright 1984-2004 The MathWorks, Inc.
                  Version 7.0.1.24704 (R14) Service Pack 1
                             September 13, 2004
                                                                                
                                                                                
  To get started, select MATLAB Help or Demos from the Help menu.
                                                                                
>> set_gb_mesh
"
Matlab will pop up a PDE Toolbox window. In the window,
Click `\partial\Omega`, Select `Boundary` and then `Export ....`
The zero Dirichlet B.C. is the default. Do nothing. Otherwise click
`boundary`and `specify boundary condition` and then `Export....`
Back to the Command Subwindow, make your selections about the mesh you want.
"
Is the geometry correctly set? If no, please modify. If yes, press any key.
Need a Global Refinement? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Need Subdomain Refinement? 1-yes,0-no=0
Need a Selective Refinement? 1-yes,0-no=0
Want to plot the mesh? 1-yes,0-no=0
Is the mesh O.K.? If no, please refine. If yes, press any key.
>> solve
Input nth Number of the Solution You Want to Find, nth=1
Input Minimax Index of the Solution You Want to Find, MI=1
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=10
Is the nonlinear term homogeneous? 1-yes,0-no=1
......................
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001

Input Maximum Iteration Number it_max=41
.....................
Plot the Solution? 1-yes,0-no=1
Generate a spars mesh for graphing? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 1
"
To make an eps copy of the figure, go to the window Figure 1, Click
'file' and select 'Export Setup', select 'Export' and then 'EPS file'.
Then click 'file' and 'save as', and give a name. See fig1.eps
"
"
Modify initial.m by uncommenting L20, L26, L27 and then save the file
"
>> solve
Input nth Number of the Solution You Want to Find, nth=2
Input Minimax Index of the Solution You Want to Find, MI=2
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=10
.....................
It_n > It_max, want more Minimax iteration? 1-yes, 0-no=0
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001
Input Maximum Iteration Number it_max=6
.....................
Plot the Solution? 1-yes,0-no=1
Generate a spars mesh for graphing? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 1
"
To save the figure, in the window Figure 1, click 'file' and 'save as' and give
a name. See fig2-a.eps
"
"
Modify initial.m by commenting L20 and uncomenting L21 and save the file.
"
>> solve
Input nth Number of the Solution You Want to Find, nth=3
Input Minimax Index of the Solution You Want to Find, MI=2
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=10
.......................
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001
Input Maximum Iteration Number it_max=6
.......................
Plot the Solution? 1-yes,0-no=1
Generate a spars mesh for graphing? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 1
"
To save the figure, in the window Figure 1, click 'file' and 'save as' and give
a name. see fig2-b.eps
"
"
Modify initial.m by commenting L21 and uncomenting L24 and save the file.
"
>> solve
Input nth Number of the Solution You Want to Find, nth=4
Input Minimax Index of the Solution You Want to Find, MI=4
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=10
.............................
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001
Input Maximum Iteration Number it_max=6
............................
Plot the Solution? 1-yes,0-no=1
Generate a spars mesh for graphing? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 1
"
To save the figure, in the window Figure 1, click 'file' and 'save as' and give
a name. See fig3-a.eps
"
"
Modify initial.m by commenting L24 and uncomenting L22 and save the file.
"
>> solve
Input nth Number of the Solution You Want to Find, nth=5
Input Minimax Index of the Solution You Want to Find, MI=2
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=10
.......................
It_n > It_max, want more Minimax iteration? 1-yes, 0-no=0
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001
Input Maximum Iteration Number it_max=4
.......................
Plot the Solution? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 1
"
To save the figure, in the window Figure 1, click 'file' and 'save as' and give
a name. See fig2-c.eps
"
"
Modify initial.m by commenting L22 and uncomenting L23 and save the file.
"
>> solve
Input nth Number of the Solution You Want to Find, nth=6
Input Minimax Index of the Solution You Want to Find, MI=2
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=10
.........................
It_n > It_max, want more Minimax iteration? 1-yes, 0-no=0
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001
Input Maximum Iteration Number it_max=4
.........................
Plot the Solution? 1-yes,0-no=1
Generate a spars mesh for graphing? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 1
"
To save the figure, in the window Figure 1, click 'file' and 'save as' and give
a name. See fig2-d.eps
"
"
Modify initial.m by commenting L23 and uncomenting L25 and save the file.
"
>> solve
Input nth Number of the Solution You Want to Find, nth=7
Input Minimax Index of the Solution You Want to Find, MI=4
list [MI-1 solution numbers] for the support index. sid= [1 5 6]

sid =

     1     5     6

Is sid correct? 1-yes, 0-no= 1
Plot the Initial Guess? 1-yes,0-no=0
Using Minimax Method? 1-yes,0-no=1
Starting Minimax Method. Input its accuracy = 0.001
Input Maximum Iteration Number it_max=15
.......................
It_n > It_max, want more Minimax iteration? 1-yes, 0-no=0
Using Newton Method? 1-yes,0-no=1
Starting Newton Method. Input its accuracy = 0.000001
Input Maximum Iteration Number it_max=6
................................
Plot the Solution? 1-yes,0-no=1
Generate a spars mesh for graphing? 1-yes,0-no=1
Need Another Global Refinement? 1-yes,0-no=0
Is the Solution Correct? 1-yes (save), 0-no (no save)= 0
"
To save the figure, in the window Figure 1, click 'file' and 'save as' and give
a name. See fig3-b.eps
"
>> 




