%[text] # Oblique Shock Waves
%[text] Compressible Fluid Mechanics, AA 504, Autumn 2026, UW
%[text] Instructor: Dr. Breidenthal
%[text] Assignment: Homework \#5
%[text] Author: Emmanuel Rodriguez
%[text] [emmanueljrodriguez.com](https://emmanueljrodriguez.com/)
%[text] Date: 11NOV2026
%[text] Location: Renton, Seattle, WA
%%
%[text:tableOfContents]{"heading":"Table of Contents"}
%[text] 
%%
clear % Clears workspace
clc % Clears command window
close all % Closes all figures
%%
%[text] ## Problem 1. Flow Visualization
%[text] ### Problem Statement
%[text] Based off of the movie "Flow Visualization" \[3\], write one paragraph on the most interesting aspect of the movie to you.
%%
%[text] ### Statement
%[text] One of the most surprising moments in *Flow Visualization* comes when the researchers widen the angle of a diffuser and the flow begins to oscillate, even though the incoming water remains steady and symmetric. The hydrogen bubbles show water near one wall slowing down and then reversing direction as it encounters rising pressure. This creates a pocket of recirculating flow that pushes the main stream away from the wall. As the main stream shifts, it changes the pressure field enough to wash out the pocket. Then the pocket forms again, and the cycle repeats. What makes the demonstration so striking is that a simple change in geometry can turn a steady inflow into a repeating pattern of separation and recovery.
%%
%[text] ## Problem 2. Oblique Shock Waves - Exact Theory
%[text] ### Problem Statement
%[text] A flow at M1 = 2.3 approaches a ramp of 4 degrees.  The upstream static pressure is p1.  Determine the pressure increase, the wave angle, and the total pressure change due to the turn using exact theory.
%%
%[text] ### Analysis
%[text] #### Wave Angle
%[text] The wave angle $\\beta$ is the angle that an oblique shock wave makes with the direction of the oncoming supersonic flow.
%[text] In aerodynamics and propulsion engineering, controlling the wave angle is critical for reasons such as minimizing pressure loss. In supersonic engine inlet design, for example, angled ramps or cones are used to create a series of weak oblique shocks with small wave angles to slow the air gradually with much lower energy loss and in turn increasing engine efficiency.
imshow('Oblique_Shock.png'); %[output:7b1f542b]
%%
%[text] <u>Numerical Solution</u>:
clear;
clc;

M1 = 2.3;       % Upstream Mach number
theta = 4;      % Flow deflection angle [deg]
gamma = 1.4;    % Ratio of specific heats for air

mu = asind(1/M1);  % Mach angle [deg]

% Residual of the theta-beta-M equation.
% A shock angle beta is a solution when residual(beta) = 0.
residual = @(beta) ...
    2 * cotd(beta) .* ...
    (M1^2 * sind(beta).^2 - 1) ./ ...
    (M1^2 * (gamma + cosd(2 * beta)) + 2) ...
    - tand(theta);

% For this case, 60 deg lies between the weak and strong roots.
betaWeak   = fzero(residual, [mu, 60]);
betaStrong = fzero(residual, [60, 90]);

fprintf('Mach angle       = %.2f deg\n', mu); %[output:3f1e7af1]
fprintf('Weak shock angle = %.2f deg\n', betaWeak); %[output:195dc2bb]
fprintf('Strong shock angle = %.2f deg\n', betaStrong); %[output:354969cb]
%%
%[text] The weak shock angle of $\\beta = 28.91\\degree$ is expected for this ramp.
%[text] Since the Mach angle $\\mu$,
%[text] $\\mu = sin^{-1} \\frac{1}{M} = 25.77 \\degree$
%[text] is a characteristic angle associated with the Mach number, which acts as a "physical limit", this makes the $4\\degree$ compression turn the physically probable solution of the two.
%%
%[text] #### Pressure Calculations
%[text] <u>Static pressure increase</u>:
%[text] The velocity component normal to the shock has an upstream Mach \#, $M\_{1n}$:
%[text] $M\_{1n} = M\_1 \\sin \\beta = 1.1$
%[text] Applying the normal-shock pressure ratio relation \[1\]:
%[text] $\\frac{p\_2}{p\_1} = 1 + \\frac{2 \\gamma}{\\gamma + 1} (M\_{1n}^2 - 1) \\qquad (2.48a)$
%[text:table]{"ignoreHeader":true}
%[text] | $\\frac{p\_2}{p\_1} = 1.28$ |
%[text] | --- |
%[text:table]
%[text] The static pressure jump across the shock is 1.28 times that of the upstream static pressure.
%%
%[text] <u>Total pressure change</u>:
%[text] The downstream normal Mach \# from the normal-shock relation \[1\]:
%[text] $\\\[ M\_{2n}^2= \\frac{1+\\frac{\\gamma-1}{2}M\_{1n}^2} {\\gamma M\_{1n}^2-\\frac{\\gamma-1}{2}} \\\] \\quad (2.45)$
%[text:table]{"ignoreHeader":true}
%[text] | $M\_{2n} = 0.903$ |
%[text] | --- |
%[text:table]
%[text] The downstream Mach \#, $M\_2$:
%[text] $\\\[ M\_2=\\frac{M\_{2n}}{\\sin(\\beta-\\theta)} = 2.14\\\]$
%[text] - Note that the flow remains supersonic past the wave. \
%[text] Apply the stagnation-pressure ratio relation:
%[text] $\\\[ \\frac{p\_{0,2}}{p\_{0,1}} =\\frac{p\_2}{p\_1} \\left( \\frac{1+\\frac{\\gamma-1}{2}M\_2^2} {1+\\frac{\\gamma-1}{2}M\_1^2} \\right)^{\\gamma/(\\gamma-1)} =0.998 \\\]$
%[text] - \[**For derivation of this stagnation-pressure ratio relation see your Compressible Fluid Mechanics notes, pp. 68 - 75**\] \
%[text:table]{"ignoreHeader":true}
%[text] | $\\Delta p\_0 = -0.044\~p\_1$ |
%[text] | --- |
%[text:table]
%[text] This is the total pressure change across the weak oblique shock, in terms of the upstream static pressure; the stagnation pressure drops as expected. 
%%
%[text] ## Problem 3. Oblique Shock Waves - Linear Theory
%[text] ### Problem Statement
%[text] Using linear theory (small-perturbation theory), determine the pressure increase and the wave angle due to the turn in Problem (2).
%%
%[text] ### Analysis
%[text] #### Pressure Increase
%[text] Start with the pressure coefficient on the surface, which is related to the local surface slope $\\theta(x)$ by the relation for linearized, two-dimensional, supersonic flow \[1\]:
%[text] $\\\[ C\_p=\\frac{2\\theta}{\\sqrt{M\_1^2-1}} \\\]$    (8.38)
%[text] - \[**For derivation of this pressure coefficient relation see your Compressible Fluid Mechanics notes, pp. 78 - 82**\] \
%[text] The pressure coefficient as defined by Roshko (p. 206),
%[text] $\\\[ C\_p = \\frac{p\_2 -p\_1} {\\frac12 \\rho\_1 U^2} = \\frac{2} {\\gamma M\_1^2} \\frac{p\_2 - p\_1} {p\_1}\\\]$    (2.40)
%[text] Combining these expressions \[(8.38) and (2.40)\] gives the pressure rise due to the small compression turn:
%[text] $\\\[ \\frac{p\_2-p\_1}{p\_1} =\\frac{\\gamma M\_1^2\\theta}{\\sqrt{M\_1^2-1}} =\\frac{1.4(2.3)^2(0.069813)}{\\sqrt{(2.3)^2-1}} =0.2496 \\\]$
%[text:table]{"ignoreHeader":true}
%[text] | $\\rightarrow \\frac{p\_2}{p\_1} = 1.2496$ |
%[text] | --- |
%[text:table]
%%
%[text] #### Wave Angle
%[text] In linear theory, disturbances propagate along Mach lines set by the uniform upstream flow \[1, p. 213\]. Therefore, the predicted wave angle equals the upstream Mach angle:
%[text] $\\\[ \\beta\_{\\text{linear}}=\\mu\_1 =\\sin^{-1}\\left(\\frac{1}{M\_1}\\right) =\\sin^{-1}\\left(\\frac{1}{2.3}\\right) \\\]$
%[text:table]{"ignoreHeader":true}
%[text] | $\\\[ \\beta\_{\\text{linear}}=25.77^\\circ} \\\]$ |
%[text] | --- |
%[text:table]
%%
%[text] #### Comparison: Exact Theory v. Linear Theory
%[text:table]
%[text] | **Quantity** | **Linear theory** | **Exact weak-shock theory** |
%[text] | --- | --- | --- |
%[text] | Pressure ratio $\\(p\_2/p\_1\\)$ | $\\(1.2496\\)$ | $\\(1.2753\\)$ |
%[text] | Wave angle $\\(\\beta\\)$ | $\\(25.77^\\circ\\)$ | $\\(28.91^\\circ\\)$ |
%[text:table]
%[text] - Regarding the pressure ratio, linear theory was "off" / underpredicts by 2.375% versus the solution given by the exact theory analysis. \
%%
%[text] ## References
%[text] \[1\] Liepmann, H. W., & Roshko, A. (2001). *Elements of Gasdynamics*. Dover Publications. (Original work published 1957)
%[text] \[2\] Cengel, Y. (2018). *Fluid Mechanics: Fundamentals and Applications* (4th ed.). New York: McGraw-Hill.
%[text] \[3\] YouTube '[5. Flow Visualization](https://www.youtube.com/watch?v=nuQyKGuXJOs&t)'.

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":39.5}
%---
%[output:7b1f542b]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAdkAAAEdCAYAAABAPh2gAAAAAXNSR0IArs4c6QAAH4ZJREFUeF7tnc9rFlf3wK9\/QDFkoYtCLKUkdJXETQ1dpPVdx1ULWuhS0UWhRRelKFKU0oWi4CKi7goq7c7QQqGmdCEJLoxZdGFwk2yKrswf0Prlzrf36WSc55kfzz333jPzCbz0TZ6Zc898znU+OXd+ZN\/k5ORrwxcEIAABCEAAAt4J7EOy3pkSEAIQgAAEIJARQLJMBAhAAAIQgIAQASQrBJawEIAABCAAASTLHIAABCAAAQgIEUCyQmAJCwEIQAACEECyzAEIQAACEICAEAEkKwSWsBCAAAQgAAEkyxyAAAQgAAEICBFAskJgCQsBCEAAAhBAsswBCEAAAhCAgBABJCsElrAQgAAEIAABJMscgAAEIAABCAgRQLJCYAkLAQhAAAIQQLLMAQhAAAIQgIAQASQrBJawEIAABCAAASTLHIAABCAAAQgIEUCyQmAJCwEIQAACEECyzAEIQAACEICAEAEkKwSWsBCAAAQgAAEkyxyAAAQgAAEICBFAskJgCQsBCEAAAhBAsswBCEAAAhCAgBABJCsElrAQgAAEIAABJMscgAAEIAABCAgRQLJCYAkLAQhAAAIQQLLMAQhAAAIQgIAQASQrBJawEIAABCAAASTLHIAABCAAAQgIEUCyQmAJCwEIQAACEECyzAEIQAACEICAEAEkKwSWsBCAAAQgAAEkyxyAAAQgAAEICBFAskJgCQsBCEAAAhBAsswBCEAAAhCAgBABJCsElrAQgAAEIAABJMscgAAEIAABCAgRQLJCYAkLAQhAAAIQQLLMAQhAAAIQgIAQASQrBJawEIAABCAAgV5K9p9\/\/jF\/\/\/031YcABCAAASUEPvroI\/Po0SMl2f6XZm8l++rVK3XFImEIQAACfSXw+vVrMz8\/b3Z2dlQh6LVkbdH4ggAEIACBtAns27fPINm0a7QnO7tcbDtZJKuoaKQKAQj0lgCSVVZ6JKusYKQLAQj0mgCSVVZ+JKusYKQLAQj0mgCSVVZ+JKusYKQLAQj0mgCSVVZ+JKusYKQLgUgE3Mnd\/TdSGr0fFskqmwJIVlnBSBcCkQkg2bgFQLJx+TceHck2RsYOEOgtAQQbv\/RINn4NGmWAZBvhYmMI9JIAS8XplB3JplOLWpkg2VqY2AgCvSWAYNMqPZJNqx6V2SDZSkRsAIHeEmB5OL3SI9n0ajIyIySrrGA9Tnd9fd38\/PPP5vLly+b8+fPmk08+MbOzswMi9uRjv4a9vSz\/edW2oTFL5TOuJOliQ8+E6vGQbDWjpLZAskmVg2SGELh\/\/745ceLEG5\/eu3fPHD9+PPt5laiQbLPplRf0uLJuNjJbjyKAZJXNDySrrGA9THdzc9PMzc2ZpaUlc+nSpax7tT+7cOGCWVlZMU+fPs1+1kSyqWGsyr1tvuPIkS62LXXZ\/ZCsLF\/v0ZGsd6QE9Ezg6tWr5ty5cwOZuvBOvleuXDFnz54dSNZK1wrYfj148GCQzahO1i5Ff\/fdd9m2VuRW6m7ZuSjA4vc2j5s3b2b\/O336tFleXi4l8PLlS3Pjxo1sudt+vXjxwhw4cGBPF26PxR6r\/e\/nn38++Hxra8tcu3Zt6BiORb6zd929Ow7L5IsvvhjErNMtFWN4Li3hWhBAsi2gxdwFycakz9h1CIzq8srEacVqu17b5T5+\/DiTppOF\/a+VTpk4naDsfseOHaslWSsuK83t7W0zNTWV\/X3PX3\/91Zw8efKNQ3Nj2r96tX\/\/\/j2f5\/OxQp2Zmck+t7m6MVx+dun8zz\/\/HByX+9xK++DBg3tEb+PeunXLnDp16o1fUuqy5y901SEVbhskG461l5GQrBeMBBEk0FSyTmK7u7tmYmKiVJZlkq2z3zBZ5w\/fCj7fQbvPnLzt9\/bGLSf\/YsyqXwiK3WUdPnYf94tAValYJq4iFPdzJBuXf+PRkWxjZOwQmIBbLl5bWzNHjhwZjG6XeBcWFrKl1fxyseu8YknWdaBlmFZXV83GxoZ5\/vy5ee+997K8pSVrhW6XkxcXFwfjjSqh1PXhwNOms8MhWWWlRbLKCtbDdPM3Pn3zzTeZaEfd+PTw4UNz9OjRxsvFbpn59u3b2fJq2TXZ\/F3O+aXcul1ivnzFu3fzcs6Lrulycb6TdmMUl8CHTSO62PT\/gSHZ9Gu0J0Mkq6xgPU23ySM8eUTPnj0z09PTb3SLw25myu+bv2HI3axU\/Dx\/\/dR95jrrYqmcLMu2G3VzVdkYeakXPy8+1mSPo9jVV0m2p9NMxWEjWRVl+i9JJKusYKQbhMA4j74ESVBgELpYAagCIZGsAFTJkEhWki6xtRLom2SLS9fcUZzuzEWy6damNDMkq6xgpBuEQJ8ki2CDTClvgyBZbyjDBEKyYTgzCgRSJYBkU61MeV5IVle9DJJVVjDShYAAgT517gL4goZEskFxjz8Ykh2fIREgoJUANzvpqxySVVYzJKusYKQLAY8EePGER5iBQiHZQKB9DYNkfZEkDgR0EaCL1VUvly2SVVY3JKusYKQLAU8EuA7rCWTgMEg2MPBxh0Oy4xJkfwjoIsDdxLrqVcwWySqrH5JVVjDShcCYBFgmHhNg5N2RbOQCNB0eyTYlxvYQ0EuALlZv7bgmq7R2SFZp4UgbAi0I0MW2gJbYLnSyiRWkKh0kW0WIzyHQPQLc9KS3pkhWWe2QrLKCkS4EWhKgi20JLrHdkGxiBalKB8lWEeJzCOgngGD115BrskpriGSVFo60IdCAAJJtACvxTelkEy9QMT0kq6xgpAuBhgS4\/toQWOKbI9nEC4RklRWIdCEwJgG62DEBJrY7kk2sIFXp0MlWEeJzCOglgGD11m5Y5khWWU2RrLKCkS4EWhBgybgFtER3QbKJFmZYWkhWWcFIFwINCSDYhsAS3xzJJl4grskqKxDpQqAlAZaKW4JLfDckm3iBkKyyApEuBFoQQLAtoCnZBckqKZRLk+ViZQUjXQhUEGB5uNtTBMkqqy+SVVYw0oVATcki225OFSSrrK5IVlnBSBcCIwjwp+y6Pz2QrLIaI1llBSNdCNSQLF1sd6cJklVWWySrrGCkC4EhBOhi+zE1kKyyOiNZZQUjXQjUvCYLqG4SQLLK6opklRWMdCFQQoBHdvozLZCsslojWWUFI10IDJGs\/fHr16\/h03ECSFZZgZGssoKRLgQKBPJdrPsI2XZ3miBZZbVFssoKRroQGCLZ\/I\/tiZjOtptTBckqqyuSVVYw0oVAjkCda7EIt1tTBskqqyeSVVYw0oXAvwSaPrLDs7PlU8f9EpL\/NOXldiSr7BSAZJUVjHQhYIxpKlgHja72\/9lpEWrZZEeyyk4BSFZZwUgXAmNIto+y1S7V4oRHsspOAUhWWcFIFwIl12TbQuniEnLXpIpk287uRPZDsokUgjQgUJNAnZudaoYabKZpGbnrEq2qHZ1sFaHEPkeyiRWEdCBQQUBSiJKx2xa271Klk207cxLZD8kmUgjSgEANAhJdbI1hg22i7U7fYGBKLhHMz8+bnZ2dGCm0HnPf5ORk795JhmRbzxfRHbe2tswPP\/xgLl++nI3z8OFDc\/ToUdExmwbPdz0pdkBNj0fD9qGuoYaqJ11q81nHcnFzZlH3QLJR8ZcOvrm5aebm5t747MGDB2ZpaSn7+dWrV83Zs2ejJo9kw+IPJdj8UfkeE6mOP2eQ7PgMg0ZAskFx1xrs2LFjZmVlZWj3Wnaisj97+vRpJufTp0+b5eXlbKwzZ86YmzdvZj\/76quvzPT0dPbzly9fZp3yuXPnsu9fvHhhDhw4kP1\/F98K\/e233zbffvut+euvv8yFCxfMnTt33tjOPrhf7Hzs98+ePTPXrl3Lxj9\/\/ry5dOnS4PjdLxJled24cWPQwV+5ciX6LxO1iia8kZZlYiQqPBFyj2+xXCzP2ssISNYLRq9BrGCtaO2XFd3JkycHHWxegm7QvOTsz27dupXtY5ecZ2Zm9uS2vb1tpqamMmG6pWi7QV7MxROlFaTbtmy7YZItQnFv0RmVl\/ulIL9vym\/f8Vr4IcHy3aTvzrJJ\/mVLyEi1CUE\/29LJ+uEYLAqSDYa60UCrq6vmf\/\/732Cfe\/fumePHjw++L55s7fdum93dXbN\/\/\/5MpFa2Vqr2BolDhw4NBJxPxna1Bw8eHPyZNHfifPXqlZmYmMg2XVtbM++++27pdsMk6\/JxUnWydIK33xfzyo9tj4Gv\/97uFFOwZb\/c2Z\/1\/RegGPMTycagPsaYSHYMeAF2tbK9fv16tnycF22ZZK0U82Iqu1PTdsb22q79soKzy7aPHz\/OOlV3whx1rbXYVbkTbdlycf4EXLZfHp\/LK9\/F2w76448\/Tu6GrwBlLx0itGRHdamhc4nFPMVxkWyKVRmRE5LVUbAmEnNHVCZZJ0V3TdQK94MPPmjUoTaVseuCivsVybvP7S8WGxsb5vnz59n1XLqlve8qlpqxTZd+Ea1UJUbHRbJxuLceFcm2Rie2Y3Gp2A1kb2yanZ3NvnUnRHf9teyEV3bt091INOrap3QnOyqv4rXiPi9J+r7ZqalE607wsmu1dfdlu+YEkGxzZlH3QLJR8Q8d3Ir2999\/H9xwZO\/UdXcG253cHchOmsO6CidTuxz72WefDa7r2uuwFy9ezDpFG8PeZeyWo6Ula\/NfX183CwsL2Q1d+bzs9eQff\/zRnDp1KmPT57uLx5WslFSHTVo62zDnEiQbhrO3UZCsN5QEgoA3Am2EFVqqZQfbJm9v0HoSCMkqKzSSDVMwuwyaf040zKiMopVAVRdbdr2da9daq90sbyTbjFf0rZFs2BLY65FPnjwxd+\/efeP517CZMFqqBLoiULpamRmGZGW4ikVNXbLD7pAVAxIosH3cxr49yb1xKdCwDKOEgHv2WHt3imj9Tzgk65+paMTUJSt68BGC08lGgK5oyKplYkWHMkhVk2g13CmNZJX9K0CyYQpm75r9+uuvzeHDh83i4uKeO4XDZMAomghoEpMmrsVcU7hZrCk\/JNuUWOTtkWyYAnDjUxjOmkfpYhfr6pHKLw0apVr2i4G9jMAfCFDyrx3JKikUaXaaQJcFO0wSvgvaBYHWYUInW4dSQtsg2YSKQSq9JZBKpxeqAD6Oty9SpZMNNSuFxkGyQmAJC4GaBHwIp+ZQqjfrq1SRrOppawySVV5A0ldPoE9LxfliVf1ygVTLpzbLxcr+ySNZZQUj3U4RyIumSjqdOvB\/D6Z4\/Plj1P6MsFS9kKwUWaG4SFYILGEhUEGgT4Ite6nMsL83zMQZTQDJKpshSFZZwUi3cwS62MG2WertIgeJyYpkJagKxkSygnAJDYEG3axmWG2kqvl4Y+aOZGPSbzE2km0BjV0gMCYB7Tc7SUmVbrZ6YiHZakZJbYFkkyoHyfSEgJOUlpt7pKRaVm5EyzXZTp0GkGynysnBKCCQmkSqbkqKhTQ1TrE4FMelk02lEjXzQLI1QbEZBDwQSEEcIbvScZGlwGvcY\/C9P5L1TVQ4HpIVBkx4CPxLINYjO5qkOqxrYxL9RwDJKpsNSFZZwUhXLYFQktUsVbXFDZg4kg0I28dQSNYHRWJAYDQBScF2XaosGe+dW0hW2dkGySorGOmqJtBGGF2XaN2CtmFXN7am7ZCspmoZ\/kCAsnKRrmICdSSR6p2+KWCvwy+FPKVzQLLShD3Hp5P1DHREuPX1dXPkyJFwAzJSEgTcSbFMEnSpzUqEaI1Bss3mTPStkWy4EqysrJhffvnFHD582CwuLprp6elwgzNSNAJOpPbFE0g1Whk6MzCSVVZKJBu+YFtbW+bJkyfm7t275s6dO+bAgQPhk2DEIASQqn\/Mfe9mkaz\/OSUaEcmK4i0NjmTDM48x4qhl4hj5dGnMPosWySqbyUg2XMFYLg7HOvZIko\/sxD62VMbvq2iRbCozsGYeSLYmKA+bceOTB4hKQtDFhilUH0WLZMPMLW+jIFlvKAkEgYwAXWzYidA30SLZsPNr7NGQ7NgICQCBPQToYpkQkgSQrCRdgdhIVgAqIXtPoG\/dVeyC94k3ko092xqOj2QbAmNzCIwgQBcbZ3q0kezq6qr56aefzM2bN83p06fNp59+ao4ePRrnABqMimQbwEphUySbQhXIoQsEEGzcKjYR7f37982JEyeyhLe3t82hQ4ey\/\/\/gwQOztLQU90AqRkeySZfnzeSQrLKCkW6yBJqc5JM9COWJ1a3BmTNnsg7WfhXfxGW\/T\/kLyaZcnZLckKyygpFukgTqntyTTL5DSdWtQ\/5NXHnJ2mXj5eXlpIkg2aTLQyerrDykq4AAj+ykV6Qq2eYla7O3cv3+++\/N\/v370zuYQkZINvkS7U2QTlZZwUg3OQJci02uJHueVS7LLi\/ZV69emYmJiUy0qXex9liQbHrzbWRGSFZZwUg3KQJ0sUmVo3Yyw5aL7927Z44fP147TowNkWwM6mOMiWTHgMeuEPiXQNXyJKDCExhVk2GStVly45NcrfZNTk6mfVuZwLEjWQGohOwdASSbXsmRbII1QbLpFYWMIJAqAdcNpd75pMovRF7DRJvvZNfW1szCwkKWztOnT83s7GyI1FqPwXJxa3RxdqSTjcOdUccjULw7dNgy34ULF8zly5f3DOZDilU3OxXzO3\/+vLl06dIbBy2V33h0u7V3mWiL9bEvoPjyyy9545Nw6VkuFgZMeAj4JLC7u5vdFeq+Xrx4YQ4cOLBniPxLB+wH9k5SH49p1Fkersrv5cuX5uLFi4OXIgz7RcEns77GKtareE1WExc6WU3VMsbQySorGOnuIWBPOPaOUPuKvLJX4q2srJhjx44N9vHZxdYpxaj8bG72y3d+dfLq2zZINo2K08mmUQeygEBtAvbk6d49a5f8rGjzX8Vu0qdk63Szo\/KzXbZ9AUK+G\/eRX214Pduw+LiVO3xtzOlklU1cOlllBSPdNzpZe5Lc3Nw0c3Nz5sqVK+bs2bPZNvYl8PaZR19Lg22eic1fu7U55fNbX183R44c8ZYfU6MfBJCssjojWWUFI91SydofOpm66652GdZ2tr4lW6eDdUm6bW0ubnnY5We7bHt92Fd+TI1+EECyyuqMZJUVjHQrJWvFOjMzY\/744w9z8uRJ7xJrI9n8tWGX3\/T0dHYsSDbcpG5Su3BZNRsJyTbjFX1rJBu9BCQwBoGy62z2HbSLi4vm\/fffz555LJOYfXTGfrnHe+pel2t6knbb568Nu\/zc6\/tGSXZrayv7hSG\/zDwGrt7v2rR+KQJDsilWZUROSFZZwUh3aCfrhGQ3yL+DdpTE3GdVkq27XbE8+ZN60\/xu375t3nrrLfPOO+8MXpZQlSfTo5qAdtEi2eoaJ7UFkk2qHCTTgMDOzo45dOhQdnfx1NRUtqd7LvbZs2fGLscW7y4uPidbR575m5eaSK5NfsPi2xyGvdCiATI2\/ZeAZtEiWWXTGMkqKxjpZgTy3alDYgW1urpqrl+\/PniUZ9h2bp8mkm2Cvjiuk2c+v7Lc7BhlorXbanjlXxNGMbdFsnHo85xsHO6MCoFoBKokm8LJ2D6e9Ntvvw0eTYoGq2MDp1DbNkjpZNtQi7gPnWxE+AwdncAoyRZvqmqyVOzzwOxNWmXvPfY5Rh9jIdnwVaeTDc+cESEQjUD+eu0ogcY8GdsXathXRrov+xdj7Ass+PJDIGZt2x4BnWxbcpH2o5ONBJ5hoxKoulbrkot5Ei4K1ubk6w8cRIWf0OAx69sWA5JtSy7Sfkg2EniGTZpA2zuKkz4okusEASSrrIxIVlnBSDcIgaobooIkwSAQKCGAZJVNCySrrGCkK06ALlYccVIDaFsyRrJJTZ\/qZJBsNSO26A8BBNufWrsjRbLhas7dxeFYMxIEkiOQyiM7yYHpQUKaREsnq2xC0skqKxjpihGgixVDm3xgJBumRHSyYTgzCgSSI0AXm1xJgiaUkmTzj5cNe8Wm\/fn8\/Lyx78fW9IVkNVWLXCHgkQBdrEeYSkPFEm3ZM9sOIZJVOpnyabNc3IEicgheCMQ6yXpJniBeCEjMgVESrUoayVYRUvA5klVQJFIUJUAXK4pXVXAfkh1HqkVYSFbV9ClPFsl2oIgcQmsCCLY1uk7u2FSyPoVaBhTJdmCaIdkOFJFDaE2g6Um19UDsqIbAqDkhLVU6WTXTpH6iSLY+K7bsFgEE2616+jqa4p3mvuK2iUMn24ZaYvsg2cQKQjpBCPDIThDMyQ8SujNtCgTJNiWW4PZINsGikJI4Aa7FiiNOcoDUpcpycZLTZrykkOx4\/NhbHwG6WH01a5uxNqki2baVTng\/JJtwcUhNlADXZEXxRgmuXapINsq0kR0UycryJXq6BJBsurWpm5mUVO21UKnYdY\/Nbsc12Sa0Et0WySZaGNISIeBOnGUnL5EBCToWgViiQ7JjlW3ozry7WIYrUSGQBAFudkqiDCOTiCXVsmXaFHKhk01\/zlZmSCdbiYgNOkKA5eG0CpmCxEYRSaGbRbJpzdlW2SDZVtjYSRkBBBu\/YKlLNcVuFsnGn7djZ4Bkx0ZIAAUEWCoOXyRtUkWy8nOEa7LyjBkBAkEJ8EysHG7tEq1DJvaSMZ1snSolvg2dbOIFIr2xCNDBjoVvz87FO7ORrD+2wyIhWXnG4iMgWXHEDJAAAa7JNitCHYHG7vKaHVG7rWMfI5JtV7ek9kKySZWDZAQIINhqqHWkWhbFSaDt\/k+fPjWzs7NZ6M3NTTM3N1edbMAtkKxf2FyT9cuTaBCISoCl4tH424pxmGybxtve3jZTU1NmZWUlC7m0tJTEW5aKxxdTtHSyUU8hfgank\/XDkShpEei7YJsKL0b1il2w\/Z5udm8lkGyMmel5TCTrGSjhkiDQtyXilKRat\/Mrk+zu7q6ZmJhIYg65JOoej0TSSFaCauCYSDYwcIYTJ9AHwaYk1bbLx2WStbFSOzYk6++fLNdk\/bEkEgSiEOjic7GpSadOYeuIadgfaUjteOscSx0mbbahk21DLbF96GQTKwjpjEWgC9diU5NM24JUyUlLJ2uPv+pY2jKq2g\/JVhFS8DmSVVAkUqxFQItguyLROkUZJacyyW5tbZmZmZk6oYNug2T94Ga52A9HokAgKoHUrsn2SapNrs86yZ45cybbbXl52Vy9etWcO3cu6vxpcgzSidLJShMOEJ9ONgBkhghGIAXB9l2qxWIP6wK1PCfLcrG\/f750sv5YEgkCQQnEWipGqOOVeW1tzczPz2dBNjY2zMLCwngBhfZmudgPWCTrhyNRIBCUQEjBItWgpe39YCwXd2AKsFzcgSL2+BB8Lw8j0R5PpgQPHckmWJSmKSHZpsTYPiUC43axSDWlapJL2fXs4s\/cnLfL7Ds7O6qgsVysqlwk23cCbV48gVTjzJpY1zTjHK2\/Uelk\/bGMFolONhp6Bh6TQJ0uFqmOCdnT7ki2HUgk245bUnsh2aTKQTI1CRS7WLvbsNf01QzJZhBoTED6lzgk27gk6e0wSrLSEyg9GmQEAQhAIB0CSDadWrTOBMm2RseOEIAABEQJIFlRvGGCI9kwnBkFAhCAQFMCSLYpsQS3R7IJFoWUIAABCAy5z4BHeJRNDSSrrGCkCwEI9IYAnWwHSo1kO1BEDgECEOgkASTbgbIi2Q4UkUOAAAQ6SQDJdqCsSLYDReQQIACBThJAsh0oK5LtQBE5BAhAoJMEkGwHyopkO1BEDgECEOgkASTbgbIi2Q4UkUOAAAQ6SQDJdqCsSLYDReQQIACBThJAsh0oK5LtQBE5BAhAoJMEkGwHyopkO1BEDgECEOgkASTbgbIi2Q4UkUOAAAQ6SQDJdqCsSLYDReQQIACBThJAsh0oK5LtQBE5BAhAoJMEkGwHyjpKsh04PA4BAhCAQKcI8Fd4lJUTySorGOlCAAK9JoBklZV\/amrKbGxsKMuadCEAAQj0m8D8\/LzZ2dlRBWHf5OTka1UZe0r2ww8\/9BSJMBCAAAQgEILAo0ePQgzjdYzeStYrRYJBAAIQgAAESgggWaYFBCAAAQhAQIgAkhUCS1gIQAACEIAAkmUOQAACEIAABIQIIFkhsISFAAQgAAEIIFnmAAQgAAEIQECIAJIVAktYCEAAAhCAAJJlDkAAAhCAAASECCBZIbCEhQAEIAABCCBZ5gAEIAABCEBAiACSFQJLWAhAAAIQgACSZQ5AAAIQgAAEhAggWSGwhIUABCAAAQggWeYABCAAAQhAQIgAkhUCS1gIQAACEIAAkmUOQAACEIAABIQIIFkhsISFAAQgAAEIIFnmAAQgAAEIQECIAJIVAktYCEAAAhCAAJJlDkAAAhCAAASECCBZIbCEhQAEIAABCCBZ5gAEIAABCEBAiACSFQJLWAhAAAIQgACSZQ5AAAIQgAAEhAggWSGwhIUABCAAAQggWeYABCAAAQhAQIgAkhUCS1gIQAACEIAAkmUOQAACEIAABIQIIFkhsISFAAQgAAEIIFnmAAQgAAEIQECIAJIVAktYCEAAAhCAAJJlDkAAAhCAAASECCBZIbCEhQAEIAABCCBZ5gAEIAABCEBAiACSFQJLWAhAAAIQgACSZQ5AAAIQgAAEhAggWSGwhIUABCAAAQggWeYABCAAAQhAQIgAkhUCS1gIQAACEIAAkmUOQAACEIAABIQIIFkhsISFAAQgAAEIIFnmAAQgAAEIQECIAJIVAktYCEAAAhCAAJJlDkAAAhCAAASECCBZIbCEhQAEIAABCCBZ5gAEIAABCEBAiACSFQJLWAhAAAIQgACSZQ5AAAIQgAAEhAggWSGwhIUABCAAAQggWeYABCAAAQhAQIjA\/wGlAU+Hw95yYAAAAABJRU5ErkJggg==","height":228,"width":379}}
%---
%[output:3f1e7af1]
%   data: {"dataType":"text","outputData":{"text":"Mach angle       = 25.77 deg\n","truncated":false}}
%---
%[output:195dc2bb]
%   data: {"dataType":"text","outputData":{"text":"Weak shock angle = 28.91 deg\n","truncated":false}}
%---
%[output:354969cb]
%   data: {"dataType":"text","outputData":{"text":"Strong shock angle = 88.07 deg\n","truncated":false}}
%---
