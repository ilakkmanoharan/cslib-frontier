"""Directed escape sets vs irrelevant positive edge weights."""
import unittest

def escape(vertices, edges, terminal):
    rev={v:set() for v in vertices}
    for u,v,_ in edges: rev[v].add(u)
    seen=set(terminal);todo=list(terminal)
    while todo:
        for p in rev[todo.pop()]-seen:
            seen.add(p);todo.append(p)
    return seen

class TestCausalEscape(unittest.TestCase):
    V=set("abcd")
    E=[("a","b",1),("b","a",1),("c","d",2)]
    def test_conformal_weight_control(self):
        self.assertEqual(escape(self.V,self.E,{"d"}),{"c","d"})
        self.assertEqual(escape(self.V,[(u,v,7*w) for u,v,w in self.E],{"d"}),{"c","d"})
    def test_add_escape(self):
        self.assertEqual(escape(self.V,self.E+[("b","c",3)],{"d"}),self.V)
    def test_remove_escape(self):
        self.assertEqual(escape(self.V,self.E[:2],{"d"}),{"d"})
    def test_direction_matters(self):
        self.assertEqual(escape(self.V,self.E+[("d","b",1)],{"d"}),{"c","d"})
