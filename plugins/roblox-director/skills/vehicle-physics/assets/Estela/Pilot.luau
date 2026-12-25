--!strict
-- Solo estado transitorio. El servidor obtiene uid del Player de la conexión.
export type State={uid:number,epoch:number,seq:number,last:number,gas:number,steer:number,brake:number}
local function bounded(n:number,lo:number,hi:number):boolean
    return type(n)=="number" and n>=lo and n<=hi
end
local function start(uid:number,epoch:number):State
    assert(bounded(uid,-1e12,1e12) and uid%1==0 and uid~=0)
    assert(bounded(epoch,1,1e12) and epoch%1==0)
    return {uid=uid,epoch=epoch,seq=0,last=-1,gas=0,steer=0,brake=1}
end
local function accept(s:State,uid:number,epoch:number,seq:number,gas:number,
    steer:number,brake:number,now:number):(State,string)
    if uid~=s.uid or epoch~=s.epoch then return s,"pilot" end
    if not bounded(seq,1,2147483647) or seq%1~=0 or seq<=s.seq then return s,"sequence" end
    if not bounded(now,0,1e12) or now-s.last<1/40 then return s,"rate" end
    if not bounded(gas,-1,1) or not bounded(steer,-1,1) or not bounded(brake,0,1) then
        return s,"input"
    end
    return {uid=uid,epoch=epoch,seq=seq,last=now,gas=gas,steer=steer,brake=brake},"accepted"
end
local function read(s:State?,now:number):(number,number,number)
    if not s or s.seq==0 or not bounded(now-s.last,0,0.35) then return 0,0,1 end
    return s.gas,s.steer,s.brake
end
return table.freeze({start=start,accept=accept,read=read})
