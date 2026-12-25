"""Controlled conformal length and diverging curvature example."""
import math
import unittest

def u(n,x):
    return sum(2.0**(-k)*math.cos(2*math.pi*2**k*x) for k in range(1,n+1))

def distance(n, samples):
    return math.fsum(math.exp(u(n,(i+0.5)/samples)) for i in range(samples))/samples

def curvature_at_zero(n):
    return (2*math.pi)**2*math.exp(-2*u(n,0))*sum(2**k for k in range(1,n+1))

class TestConformal(unittest.TestCase):
    def test_distance_bounds(self):
        for n in range(1,8):
            d=distance(n,2**(n+5))
            self.assertTrue(math.exp(-1)<=d<=math.e)
            self.assertGreater(d,1)  # Jensen, mean u=0
    def test_quadrature(self):
        for n in range(1,7):
            self.assertAlmostEqual(distance(n,2**(n+5)),distance(n,2**(n+6)),places=10)
    def test_positive_and_unbounded_curvature_lower_bound(self):
        for n in range(1,10):
            self.assertGreater(curvature_at_zero(n),(2*math.pi)**2*math.exp(-2)*(2**(n+1)-2))
    def test_uniform_tail(self):
        for n in range(1,7):
            for i in range(100):
                self.assertLessEqual(abs(u(n+4,i/100)-u(n,i/100)),2.0**(-n)+1e-14)

if __name__=="__main__":
    for n in (1,2,4,6,8):
        print(n, f"{distance(n,2**(n+5)):.9f}",f"{curvature_at_zero(n):.6f}")
    unittest.main()
