#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[
  #h1(numbered: false, new-page: false)[Solutions to Exercises — Section 1]
  #set par(leading: 0.4em)
  #columns(theme.solutions-columns, gutter: theme.solutions-column-gap)[
    #solution([1.1])[
      The only critical number is 2 since $f'=2x-4$. The endpoint values are $f(-1)=6$ and $f(4)=1$, while $f(2)=-3$. Thus the global maximum is 6 and the global minimum is $-3$. Both endpoints are local maxima since $(x-2)^2-3$ decreases as we move a short way inward from either end.
    ]

    #solution([1.2])[
      The fourth power is non-negative and has a minimum at zero. Fermat applies and $f'(0)=0$. The fifth power changes sign there, so there is no extremum despite $g'(0)=0$. The last function has a maximum at zero but slopes 1 and $-1$ from opposite sides. It fails the differentiability condition.
    ]

    #solution([1.3])[
      Fermat gives $p'(-2)=-4+b=0$, so $b=4$. Then $p(-2)=4-8+d=3$ gives $d=7$. Completing the square yields $(x+2)^2+3$, confirming the minimum.
    ]

    #solution([1.4])[
      The polynomial is continuous and differentiable, with roots $-2,0,2$. Rolle applies on the whole interval and separately on each half. There must be at least two distinct points. Solving $3c^2-4=0$ gives exactly $-2/sqrt(3)$ and $2/sqrt(3)$, one in each gap.
    ]

    #solution([1.5])[
      The function is undefined at zero. It is neither continuous on $[-1,1]$ nor differentiable throughout $(-1,1)$. Its derivative $-2/x^3$ never vanishes where defined.
    ]

    #colbreak()
    #solution([1.6])[
      The logarithm is continuous and differentiable for positive inputs. The secant slope is $1/(e-1)$. Equating this to $1/c$ gives $c=e-1$. Since $e approx 2.718$, we have $1<c<e$.
    ]

    #solution([1.7])[
      If velocity existed throughout the open interval, the Mean Value Theorem would give some instant with velocity
      $ (42-12)/(8-2)=5 "m/s". $
      The strict inequality is therefore impossible. A constant velocity of 5 m/s would meet the readings if equality were allowed.
    ]

    #solution([1.8])[
      Let $g(x)=x^2+sin x$. Its derivative equals $f'$ throughout $RR$. Therefore $f-g$ is constant. At zero the difference is $4-0=4$, so $f(x)=x^2+sin x+4$ for every real input.
    ]

    #solution([1.9])[
      The logarithm satisfies the hypotheses on this positive interval. Its derivative lies between $10/11$ and 1, strictly so in the interior. Multiply by the step $1/10$ and use $ln 1=0$ to obtain
      $ 1/11 < ln(1.1) < 1/10. $
    ]

    #solution([1.10])[
      Set $f(x)=x^3+2x-5$. The values $f(1)=-2$ and $f(2)=7$ give a root by continuity. Since $f'=3x^2+2$ is positive on $RR$, Rolle rules out any second real root. Between 1 and 2 the stronger bound $f'>=5$ holds. At $p=1.33$ we get $f(p)=2.352637+2.66-5=0.012637$. Thus the absolute error is at most $0.012637/5=0.0025274$.
    ]
  ]
]
