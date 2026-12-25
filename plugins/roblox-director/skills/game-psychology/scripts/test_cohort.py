import unittest
from cohort import rates, compare
class Funnel(unittest.TestCase):
    def test_conditional(self):
        x=compare([100,80,60,48,24],[100,90,81,36,22])
        self.assertEqual(x["success/entry"]["change_pp"],21)
        self.assertEqual(x["transfer/entry"]["change_pp"],-12)
        self.assertGreater(x["replay/transfer"]["change_pp"],0)
        self.assertEqual(x["replay/entry"]["change_pp"],-2)
    def test_zero(self):
        self.assertIsNone(rates([100,0,0,0,0])["success/attempt"])
        self.assertEqual(rates([100,0,0,0,0])["replay/entry"],0)
        self.assertIsNone(compare([0]*5,[1]*5)["success/entry"]["change_pp"])
    def test_invalid(self):
        for case in [[1,1,1,2,1],[1,0,0,0,-1],[1.2,1,0,0,0],[],[True,0,0,0,0]]:
            with self.assertRaises(ValueError): rates(case)
    def test_equal(self):
        self.assertEqual(rates([100]*5)["transfer/entry"],1)
if __name__=="__main__":unittest.main()

