import unittest,tempfile
from pathlib import Path
from cohorts import FILE,run,compare
class Analytics(unittest.TestCase):
 def setUp(self):
    self.rows=FILE.read_text().splitlines()
 def calc(self,rows):
    with tempfile.TemporaryDirectory() as folder:
        path=Path(folder)/'data.csv'
        path.write_text('\n'.join(rows))
        return run(path,'2026-04-08')
 def test_days(self):
    data=self.calc(self.rows)
    self.assertEqual(data['sessions'],9)
    self.assertEqual(data['duplicates'],1)
    self.assertEqual(data['funnel'],[9,6,4,3])
    self.assertEqual(data['retention']['D1']['rate'],.25)
    self.assertEqual(data['retention']['D7']['rate'],.25)
    self.assertIsNone(data['retention']['D30']['rate'])
    self.assertEqual(data['netLights'],4)
    self.assertEqual(data['ARPPU'],50)
    self.assertEqual(data['arms'],{'A':(3,1),'B':(3,1)})
 def test_missing(self):
    data=self.calc(self.rows[:1]+self.rows[2:3])
    self.assertIsNone(data['ARPPU'])
    self.assertEqual(data['experiment']['status'],'missing arm')
 def test_invalid(self):
    for x in ['s01,u1,2026-04-01,A,1,0,0,0,0,0','s10,u1,2026-04-01,B,1,0,0,0,0,0','s10,u7,2026-04-09,B,1,0,0,0,0,0']:
        with self.assertRaises(ValueError):self.calc(self.rows+[x])
 def test_ab(self):
    self.assertEqual(compare((800,90),(200,40))['status'],'sample mismatch')
    self.assertNotIn('approx95',compare((3,1),(3,2)))
    self.assertGreater(compare((1000,300),(1000,400))['approx95'][0],0)
 def test_scale(self):
    rows=[self.rows[0]]+[f's{i},u{i},2026-04-01,{"AB"[i%2]},4,20,3,3,0,0' for i in range(20000)]
    self.assertEqual(self.calc(rows)['subjects'],20000)
if __name__=='__main__':unittest.main()
