-- Sala rectangular de una planta. x,z desde cero. q en cuartos de vuelta.
local sizes = table.freeze({lamp={1,1}, desk={2,1}, sofa={3,1}, rugSolid={2,2}})
local function integer(n,lo,hi)
    return type(n)=="number" and n>=lo and n<=hi and n%1==0
end
local function size(kind,q)
    local s=sizes[kind]
    if not s or not integer(q,0,3) then return nil end
    if q%2==1 then return s[2],s[1] end
    return s[1],s[2]
end
local function center(kind,pos)
    local w,d=size(kind,pos.q)
    assert(w and integer(pos.x,0,63) and integer(pos.z,0,63))
    return pos.x+w/2,pos.z+d/2
end
local function validate(state,house)
    local room=state.rooms[house]
    if not room or not integer(room.width,2,64) or not integer(room.depth,2,64) then
        return false,"room"
    end
    local W,D=room.width,room.depth
    local blocked={}
    local count=0
    for _,item in pairs(state.items) do
        local a=item.pos
        if a and a.house==house then
            count+=1
            if item.owner~=room.owner or item.lock then return false,"ownership" end
            local w,d=size(item.kind,a.q)
            if not w or not integer(a.x,0,W-w) or not integer(a.z,0,D-d) then
                return false,"bounds"
            end
            for row=a.z,a.z+d-1 do
                for col=a.x,a.x+w-1 do
                    local index=row*W+col
                    if blocked[index] then return false,"overlap" end
                    blocked[index]=true
                end
            end
        end
    end
    if count>room.limit then return false,"budget" end
    local goal=W*D-1
    if blocked[0] or blocked[goal] then return false,"door" end
    local queue,seen={0},{[0]=true}
    local head=1
    local function add(index)
        if not blocked[index] and not seen[index] then
            seen[index]=true
            table.insert(queue,index)
        end
    end
    while head<=#queue do
        local n=queue[head]
        head+=1
        if n==goal then return true,"ok" end
        if n%W>0 then add(n-1) end
        if n%W<W-1 then add(n+1) end
        if n>=W then add(n-W) end
        if n<goal-W+1 then add(n+W) end
    end
    return false,"no_path"
end
return table.freeze({size=size,center=center,validate=validate})
