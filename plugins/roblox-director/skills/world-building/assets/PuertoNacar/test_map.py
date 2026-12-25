import unittest
from map import build,validate
class Port(unittest.TestCase):
 def setUp(self):self.items=build()
 def test_grid(self):
    self.assertEqual(validate(self.items),dict(Jardin=110,Arco=126,Taller=110,Muelle=16))
 def test_blocked(self):
    self.items.append(dict(name='Wall',pos=[0,2,-52],size=[20,4,20],solid=True,color='stone'))
    with self.assertRaises(KeyError):validate(self.items)
 def test_narrow(self):
    next(p for p in self.items if p['name']=='Muelle_Faro')['size'][0]=3
    with self.assertRaises(AssertionError):validate(self.items)
 def test_overspend(self):
    for i in range(90):self.items.append(dict(self.items[0],name='Extra'+str(i)))
    with self.assertRaises(AssertionError):validate(self.items)
if __name__=='__main__':
 if not __debug__:raise SystemExit('Run without -O')
 unittest.main()
