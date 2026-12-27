"""Exhaust the orbit-kernel optimisation in §3 for small q. Python 3.9+."""
from math import gcd, lcm, inf

def divisors(m):
    return [d for d in range(1, m+1) if m % d == 0]

def val(m, p):
    v = 0
    while m % p == 0:
        m //= p
        v += 1
    return v

def formula(n, q, d, h):
    M = q-1
    N = (q**n-1)//M
    z = gcd(M, n*d)
    assert M % d == z % h == 0
    geom, det = [], []
    for p in divisors(z//h):
        if len(divisors(p)) != 2:
            continue
        c, r = val(h, p), val(n, p)
        if c < r:
            geom.append(p**(val(M, p)-c))
        else:
            det.append(p**(val(d, p)+r-c))
    return N*max(1, sum(geom))+sum(det)

def search(n, q, d, h):
    # Characters of T x D have exponents i/M and j/d.
    # On the central generator their value has exponent (i+n*j)/z.
    M, z = q-1, gcd(q-1, n*d)
    N = (q**n-1)//M
    costs = {}
    for i in range(M):
        for j in range(d):
            kernel = gcd(z, i+n*j)
            if kernel % h:
                continue
            index = lcm(M//gcd(i,M), d//gcd(j,d))
            for geo in ([True, False] if i == 0 else [True]):
                key = kernel, geo
                costs[key] = min(costs.get(key, inf), index*(N if geo else 1))
    # Combine orbits by intersecting cyclic kernels. At least one must be geometric.
    dp = {(z,False): 0}
    for (k,g), cost in costs.items():
        for (a,b), v in list(dp.items()):
            key = gcd(k,a), g or b
            dp[key] = min(dp.get(key,inf), cost+v)
    return dp[h,True]

if __name__ == '__main__':
    count = 0
    for q in (3,5,7,9,11,13,17,19,23,25,27,29,31):
        for n in range(4,13):
            for d in divisors(q-1):
                for h in divisors(gcd(q-1,n*d)):
                    args = n,q,d,h
                    x,y = formula(*args), search(*args)
                    if x != y:
                        raise ArithmeticError((args,x,y))
                    count += 1
    for args, target in [((4,17,1,1),83520), ((4,17,1,2),41760),
                         ((4,17,1,4),5220), ((4,17,16,4),5236),
                         ((6,7,6,1),98040)]:
        if search(*args) != target:
            raise ArithmeticError(args)
        print(args, target)
    print(count, 'parameter tuples agree.')
