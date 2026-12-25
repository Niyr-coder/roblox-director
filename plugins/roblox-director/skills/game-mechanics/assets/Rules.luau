--!strict
-- Logical models only. Use monotonic integer milliseconds for jump timing.
local Rules = {}
local function integer(n:number)
    assert(n >= 0 and n < math.huge and n % 1 == 0, "nonnegative integer required")
end
function Rules.jump(graceMs:number, bufferMs:number)
    integer(graceMs)
    integer(bufferMs)
    local last = -1
    local ground, spent = false, true
    local leftAt, pressed = -math.huge, -math.huge
    return function(now:number, event:string):boolean
        integer(now)
        assert(now >= last,"out of order")
        assert(event=="land" or event=="leave" or event=="press" or event=="reset" or event=="tick")
        last = now
        if event=="reset" then
            ground,spent=false,true
            leftAt,pressed=-math.huge,-math.huge
        elseif event=="land" and not ground then
            ground,spent=true,false
        elseif event=="leave" and ground then
            ground,leftAt=false,now
        elseif event=="press" then
            pressed=now
        end
        if not spent and (ground or now-leftAt<=graceMs) and now-pressed<=bufferMs then
            spent,pressed=true,-math.huge
            return true
        end
        return false
    end
end

-- Canonical single-round state, kept server-side. No persistence.
function Rules.bridge(stock:number)
    integer(stock)
    local owner:string?=nil
    local untilMs,version=0,0
    local built=false
    local last=-1
    return function(now:number,actor:string,op:string,ticket:number?): (string,number,number?)
        integer(now)
        assert(now>=last and #actor>0)
        last=now
        if built then return "built",stock,nil end
        if now>=untilMs then owner=nil end
        if op=="reserve" then
            if stock==0 then return "empty",stock,nil end
            if owner==actor then return "reserved",stock,version end
            if owner then return "busy",stock,nil end
            owner,untilMs=actor,now+2000
            version+=1
            return "reserved",stock,version
        end
        if actor~=owner or ticket~=version then return "denied",stock,nil end
        if op=="cancel" then
            owner=nil
            return "released",stock,nil
        elseif op=="commit" then
            stock-=1
            built=true
            owner=nil
            return "committed",stock,nil
        end
        return "invalid",stock,nil
    end
end

-- Free collectible. Forced success at the cap. draw is in [0,1).
function Rules.drop(misses:number, chance:number, cap:number, draw:number):(boolean,number)
    integer(misses)
    integer(cap)
    assert(cap>0 and misses<cap and chance>=0 and chance<=1 and draw>=0 and draw<1)
    if misses+1>=cap or draw<chance then return true,0 end
    return false,misses+1
end
return Rules
