#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[The terms are $5,2,-1,-4,-7$. Each step subtracts 3, so $a_n=5-3n$. The seventh term has index 6 and equals $-13$.]

    #solution([1.2])[#image("section01/figures/exercise2.svg",width:89%)

The heights are $1/2,4/3,3/4,6/5,5/6,8/7$. Even terms lie above 1. Since $abs(b_n-1)=1/(n+1)->0$, the limit is 1.]

    #solution([1.3])[After any threshold there are both even and odd indices beyond one million. The two values 1 and $-1$ cannot both be within $1/2$ of any single number. A finite initial segment cannot determine a limit.]

    #solution([1.4])[The error is $7/(2n+3)<=7/(2n)$. Given $epsilon>0$ choose $N=floor(7/(2epsilon))+1$. For $n>=N$ this makes the error less than $epsilon$. For 0.01 solve $2n+3>700$, giving $N=349$.]

    #solution([1.5])[The student can always choose $epsilon=2/n$ after seeing $n$. Even the constant sequence 1 would pass that test. Instead fix $epsilon>0$, take $N=floor(1/epsilon)+1$ and use $1/n<=1/N<epsilon$ for all $n>=N$.]

    #solution([1.6])[Divide by $n^2$ to get $(2-1/n^2)/(5+1/n)->2/5$. Rationalise the difference to get $(3n)/(sqrt(n^2+3n)+n)=3/(sqrt(1+3/n)+1)->3/2$, using $n>0$.]

    #colbreak()
    #solution([1.7])[The error from $3/2$ is $abs(cos n)/(2n)<=1/(2n)$. The two bounds $3/2 plus.minus 1/(2n)$ tend to $3/2$.]

    #solution([1.8])[Write $u_n=1+2/(n+1)$. The second term decreases strictly to zero. The first value 2 is the least upper bound. The limit 1 is the greatest lower bound, since the terms eventually fall below any larger number.]

    #solution([1.9])[The map $g(x)=sqrt(6+x)$ is increasing and maps $[1,3]$ into itself. Since $x_1>x_0$, induction gives an increasing sequence bounded above by 3. Its limit satisfies $L^2-L-6=0$. Only 3 lies in $[1,3]$.]

    #solution([1.10])[Solve $L=6-L/2$ to get 4. Subtracting gives $y_(n+1)-4=-(y_n-4)/2$, hence $y_n=4+3(-1/2)^n$. The error is $3/2^n$. We need $2^n>300$, first true at 9.]

    #solution([1.11])[Write $b_n=(1+1/n)^n$. The first expression is $b_n^2(1+1/n)->e^2$. The second is $sqrt(b_(2n))$. Since the even terms also tend to $e$, the limit is $sqrt(e)$.]

    #solution([1.12])[The blank length starts at 1 and is multiplied by $2/3$ each time. Step $n$ adds $1/3(2/3)^(n-1)$ metre. The total is $1-(2/3)^n$ metres. The ratio lies between 0 and 1, so the limits are 0 and 1 respectively.]
  ]
]
