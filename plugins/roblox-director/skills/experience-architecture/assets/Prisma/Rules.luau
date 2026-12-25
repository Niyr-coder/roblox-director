-- Shared data only. The server owns the clock and all mutations.
local R={protocol=1, modes={
 [1]={name="Faro",period=3,width=0.20},
 [2]={name="Marea",period=2.4,width=0.14}
}}
function R.new()
 return {seq=0,score=0,best=0,nextAt=0,lastCycle=-1,season=0}
end
function R.beam(now,mode)
 local t=now/mode.period
 return math.abs((t%1)*2-1),math.floor(t)
end
function R.apply(s,seq,seen,now,season,open)
 if type(seq)~="number" or seq~=s.seq+1 then return "sync" end
 s.seq=seq
 local m=R.modes[season]
 if not open or not m then return "closed" end
 if seen~=season then return "changed" end
 if s.season~=season then
  s.score,s.season,s.lastCycle=0,season,-1
 end
 if now<s.nextAt then return "wait" end
 local x,cycle=R.beam(now,m)
 if s.lastCycle==cycle then return "used" end
 s.nextAt=now+0.3
 if math.abs(x-0.5)>m.width/2 then return "miss" end
 s.lastCycle=cycle
 s.score+=1
 s.best=math.max(s.best,s.score)
 return "hit"
end
function R.merge(old,n)
 if old==nil then old={schema=1,best=0} end
 if type(old)~="table" or old.schema~=1 or type(old.best)~="number" then return nil end
 local copy=table.clone(old)
 copy.best=math.max(old.best,n)
 return copy
end
return R
