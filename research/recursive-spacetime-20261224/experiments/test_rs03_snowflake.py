"""Exact dyadic covers for the square-root snowflake metric."""
from fractions import Fraction as F
import unittest

def covers(k):
    # m=4**k makes sqrt(1/m) exactly rational.
    m=4**k
    diameter=F(1,2**k)
    return m,diameter

class TestSnowflake(unittest.TestCase):
    def test_squared_content(self):
        for k in range(12):
            m,d=covers(k)
            self.assertEqual(m*d*d,1)
    def test_length_growth(self):
        for k in range(1,10):
            m,d=covers(k)
            self.assertEqual(m*d,2**k)
    def test_cubed_content(self):
        for k in range(10):
            m,d=covers(k)
            self.assertEqual(m*d**3,F(1,2**k))
