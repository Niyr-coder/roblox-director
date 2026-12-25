from dataclasses import replace
import unittest
from studio_policy import Snapshot,propose

class Target(unittest.TestCase):
    s=Snapshot("demo","Roblox_Studio","session1","fiction","studioA","123",1,"Edit",100,
               ("script_read","multi_edit","execute_luau","start_stop_play"))
    def test_intent(self):
        p=propose(self.s,self.s,"script_read",now=110,allow_read=True)
        self.assertFalse(p["executes"])
    def test_scope(self):
        with self.assertRaises(PermissionError):
            propose(self.s,self.s,"script_read",now=100,allow_read=False)
    def test_changed_context(self):
        for edit in (dict(studio_id="studioB"),dict(place_id="234"),dict(revision=2),
                     dict(client="other"),dict(session="session2")):
            with self.subTest(edit=edit),self.assertRaises(ValueError):
                propose(self.s,replace(self.s,**edit),"script_read",now=100,allow_read=True)
    def test_reject(self):
        for name in ("multi_edit","execute_luau","start_stop_play","save_place","submit_feedback","other"):
            with self.subTest(name=name),self.assertRaises(PermissionError):
                propose(self.s,self.s,name,now=100,allow_read=True)
    def test_freshness(self):
        for now in (99,131,float("nan")):
            with self.assertRaises(ValueError): propose(self.s,self.s,"script_read",now=now,allow_read=True)
    def test_missing_tool(self):
        with self.assertRaises(ValueError): propose(self.s,self.s,"inspect_instance",now=101,allow_read=True)
    def test_unknown_mode(self):
        for edit in (dict(mode="Client"),dict(place_id="0"),dict(server="other")):
            target=replace(self.s,**edit)
            with self.assertRaises(ValueError): propose(target,target,"script_read",now=101,allow_read=True)
