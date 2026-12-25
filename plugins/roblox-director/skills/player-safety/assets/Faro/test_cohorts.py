import unittest
import io
from cohorts import describe,report,FIELDS

class Cases(unittest.TestCase):
    row = dict(zip(FIELDS,"A,example,r1,35,10000,500,150,80,U,U,100,120,30".split(",")))
    def result_for(self,**changes):
        return describe({**self.row,**changes})
    def test_example(self):
        self.assertEqual(self.result_for()["contribution30"],"-10")
        self.assertEqual(self.result_for()["activation"],"0.300000")
    def test_age(self):
        self.assertIsNone(self.result_for(age_days="2")["d7_return"])
        self.assertIsNone(self.result_for(age_days="29")["contribution30"])
    def test_units(self):
        self.assertIsNone(self.result_for(net_unit="R")["net_over_spend30"])
    def test_zero(self):
        self.assertIsNone(self.result_for(activated="0")["cost_per_activated"])
        self.assertIsNone(self.result_for(spend="0")["net_over_spend30"])
    def test_missing(self):
        self.assertIsNone(self.result_for(impressions="")["activated_per_impression"])
    def test_invalid(self):
        for changes in (dict(activated="501"),dict(spend="NaN"),dict(d7="-1"),dict(new_players="2.5")):
            with self.assertRaises(ValueError): self.result_for(**changes)
    def test_duplicates(self):
        line=",".join(self.row.values())+"\n"
        with self.assertRaises(ValueError):
            report(io.StringIO(",".join(FIELDS)+"\n"+line+line))
