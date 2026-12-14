"""Exact extra identities actually used by the selected manuscript route."""
import sys,json,re
from pathlib import Path
if sys.flags.optimize: raise RuntimeError('Assertions must be enabled.')
from verify_odd_pair132 import add,mul,divrem,phi_poly,check_real_polynomial,norm,trace_polynomial
from verify_small_house132 import real_cyclotomic,EXPECTED
from math import isqrt

def poly(n,coeffs):
    a=[0]*n
    for j,c in coeffs.items(): a[j%n]+=c
    return a

def conj(n,a):
    b=[0]*n
    for j,c in enumerate(a): b[-j%n]+=c
    return b

def check_core(h,coeffs,target):
    a=poly(h,coeffs)
    assert not divrem(add(mul(a,conj(h,a)),[-c for c in poly(h,target)]),list(phi_poly(h)))[1]

for h,coeffs in ((11,{0:1,1:1,2:1,4:1,7:1}),(13,{0:1,1:1,3:1,9:1}),(35,{0:1,1:-1,7:1,11:-1,16:-1})):
    check_core(h,coeffs,{0:3})
check_core(7,{0:1,1:1,3:1},{0:2})
check_core(21,{0:1,1:-1,13:-1},{0:2,3:-1,18:-1})
# The second parameter family, N=6, equals (sqrt(5)+sqrt(-3))/2
# up to the displayed embedding, and has constant squared norm 2.
a=[0]*30
for j,c in ((6,1),(24,1),(12+5,1),(18+5,1)): a[j%30]+=c
assert not divrem(add(mul(a,conj(30,a)),[-2]),list(phi_poly(30)))[1]
psi7=[-1,-2,1,1]
psi21=[1,-8,8,6,-6,-1,1]
check_real_polynomial(7,psi7);check_real_polynomial(21,psi21)
actual=[]
for j in (3,6,9):
    A=divrem(add([4,0,1],[-4*c for c in trace_polynomial(j,psi21)]),psi21)[1]
    actual.append(norm(A,psi21))
assert actual==[27133,-15539,-20439]
# Verify that the manuscript table is the computed table, including floor roots.
tex=(Path(__file__).resolve().parents[2]/'paper'/'manuscript.tex').read_text(encoding='utf-8')
rows=re.findall(r'(\d+)&(\d+)&(\d+)&(\d+)\\\\',tex)
assert len(rows)==len(EXPECTED)
assert {int(e):int(v) for e,H,v,b in rows}==EXPECTED
assert all(int(b)==isqrt(int(v)) for e,H,v,b in rows)
assert 'T^6-T^5-6T^4+6T^3+8T^2-8T+1' in tex
print(json.dumps(dict(status='passed',cores=[7,11,13,21,35],target7_source21_norms=actual,manuscript_table='agrees with exact checks'),indent=2))
