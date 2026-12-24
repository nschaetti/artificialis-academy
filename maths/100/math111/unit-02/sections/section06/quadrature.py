from math import fsum

def rules(f, a, b, n):
    if n < 2 or n % 2:
        raise ValueError("Use a positive even n")
    h = (b - a) / n
    y = [f(a + i*h) for i in range(n+1)]
    ends = y[0] + y[-1]
    odd = fsum(y[1:-1:2])
    even = fsum(y[2:-1:2])
    mid = fsum(f(a + (i+0.5)*h) for i in range(n))
    trap = h * (ends/2 + odd + even)
    simp = h/3 * (ends + 4*odd + 2*even)
    return h*mid, trap, simp
