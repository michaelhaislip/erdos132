"""Exact finite checks for SMALL_HOUSE_ALTERNATIVE.md; standard library only.

Run from any directory with ordinary Python (assertions enabled).
The multiplication-matrix path reuses the baseline arithmetic routines.
The separate recurrence path imports no baseline norm/resultant routines.
Neither path verifies the structural reduction or published prerequisites.
"""
from pathlib import Path
from math import gcd, isqrt, prod
from fractions import Fraction
import json
import sys

if sys.flags.optimize:
    raise RuntimeError('Assertions must be enabled: do not use python -O.')
ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
from verify_odd_pair132 import add, mul, phi_poly, check_real_polynomial, norm, trace_polynomial, divrem

EXPECTED = {
    5: 89, 7: 881, 11: 86329, 13: 854569, 15: 10561,
    21: 1034881, 33: 9936928321, 35: 974711041921,
    39: 973717567681, 105: 712568930808430743505921,
}

def mobius_and_phi(n):
    value, mobius, phi = n, 1, n
    p = 2
    while p*p <= value:
        if value % p == 0:
            phi -= phi//p
            value //= p
            mobius = -mobius
            if value % p == 0:
                mobius = 0
            while value % p == 0:
                value //= p
        p += 1
    if value > 1:
        phi -= phi//value
        mobius = -mobius
    return mobius, phi

def mean_square(n, coefficients):
    total = Fraction(0)
    for i, a in coefficients.items():
        for j, b in coefficients.items():
            mu, phi = mobius_and_phi(n//gcd(n, i-j))
            total += Fraction(a*b*mu, phi)
    return total

def real_cyclotomic(n):
    """Recover Psi_n(T) from the reciprocal Phi_n(X), T=X+X^-1."""
    f = list(phi_poly(n))
    degree = (len(f)-1)//2
    result = [f[degree]]
    previous, current = [2], [0, 1]
    for i in range(1, degree+1):
        result = add(result, [f[degree+i]*v for v in current])
        previous, current = current, add([0]+current, [-v for v in previous])
    check_real_polynomial(n, result)
    return result

def recurrence_norms(limit):
    """Independent integer recurrence and divisor-product evaluation.

    With a=5+2*sqrt(6), a+a^-1=10 and
    N_e=a^(-phi(e)/2)*Phi_e(-a). Cyclotomic factorization gives
    U_n=product_(d|n,d>1) N_d for odd n, where U_1=1,U_3=9 and
    U_n=10*U_(n-2)-U_(n-4). This evaluates the same norms without
    constructing Psi_e or any multiplication matrix/determinant.
    """
    terms = {1: 1, 3: 9}
    for n in range(5, limit+1, 2):
        terms[n] = 10*terms[n-2]-terms[n-4]
    values = {}
    for n in range(3, limit+1, 2):
        denominator = prod(values[d] for d in range(3, n, 2) if n % d == 0)
        value, remainder = divmod(terms[n], denominator)
        assert remainder == 0
        values[n] = value
    return values

def run():
    # Exhaustive source lists after the four-term lemma.
    by_core = {h: [e for e in range(3, 3*h+1, 2) if (3*h) % e == 0 and e != 3]
               for h in (11, 13, 35)}
    assert by_core == {11: [11, 33], 13: [13, 39], 35: [5, 7, 15, 21, 35, 105]}
    assert set(EXPECTED) == {e for values in by_core.values() for e in values}
    second = recurrence_norms(max(EXPECTED))
    report = []
    for e, expected in EXPECTED.items():
        psi = real_cyclotomic(e)
        first = norm([8, 0, 1], psi)
        assert first == second[e] == expected
        lower = isqrt(first)
        assert lower*lower < first < (lower+1)*(lower+1)
        conductors = [3*h for h, orders in by_core.items() if e in orders]
        assert all(gcd(first, H) == 1 for H in conductors)
        report.append(dict(source_order=e, norm=first, square_root_floor=lower,
                           conductors=conductors, degree=len(psi)-1))
    psi7 = real_cyclotomic(7)
    a7 = divrem(add([4, 0, 1], [-4*v for v in trace_polynomial(3, psi7)]), psi7)[1]
    norm7 = norm(a7, psi7)
    assert norm7 == -91
    heights = {sign: mean_square(21, {0: 1, 1: -1, 13: sign}) for sign in (-1, 1)}
    assert heights == {-1: Fraction(7, 3), 1: Fraction(10, 3)}
    alpha = [1, -1]+[0]*11+[-1]
    conjugate = [1]+[0]*7+[-1]+[0]*11+[-1]
    expected_product = [2]+[0]*2+[-1]+[0]*14+[-1]
    difference = add(mul(alpha, conjugate), [-v for v in expected_product])
    assert not divrem(difference, list(phi_poly(21)))[1]
    print(json.dumps(dict(status='passed', target3_cases=report,
                          target7_source7_index3_norm=norm7,
                          source_sign_check={str(s): str(h) for s, h in heights.items()},
                          arithmetic_paths=['multiplication matrix determinant',
                                            'integer recurrence and divisor product']), indent=2))
    return report

if __name__ == '__main__':
    run()
