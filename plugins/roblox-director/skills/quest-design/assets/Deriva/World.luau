--!strict
-- Logical grid only. A room number is stable within one generator version and seed.
local World = {}
export type Layout = {
    seed:number, version:number, size:number, key:string,
    edges:{{number}}, distance:{number}, targets:{[string]:number}
}
function World.coords(id:number,size:number):(number,number)
    return (id-1)%size,math.floor((id-1)/size)
end
function World.distances(edges:{{number}},start:number): {number}
    local d:{number}={}
    local queue={start}
    d[start]=0
    local head=1
    while head<=#queue do
        local id=queue[head]
        head+=1
        for _,other in edges[id] do
            if d[other]==nil then
                d[other]=d[id]+1
                table.insert(queue,other)
            end
        end
    end
    return d
end
function World.make(seed:number,size:number): Layout
    assert(seed%1==0 and seed>=1 and seed<=2147483646,"seed")
    assert(size%1==0 and size>=4 and size<=16,"size")
    -- Small reproducible sampler for map layout, never for paid rewards.
    local state=seed
    local function choose(n:number):number
        state=(state*48271)%2147483647
        return 1+state%n
    end
    local edges:{{number}}={}
    for i=1,size*size do edges[i]={} end
    local stack={1}
    local visited:{[number]:boolean}={[1]=true}
    while #stack>0 do
        local id=stack[#stack]
        local x,z=World.coords(id,size)
        local options:{number}={}
        local function add(other:number)
            if not visited[other] then table.insert(options,other) end
        end
        if x>0 then add(id-1) end
        if x<size-1 then add(id+1) end
        if z>0 then add(id-size) end
        if z<size-1 then add(id+size) end
        if #options==0 then
            table.remove(stack)
        else
            local nextId=options[choose(#options)]
            visited[nextId]=true
            table.insert(edges[id],nextId)
            table.insert(edges[nextId],id)
            table.insert(stack,nextId)
        end
    end
    local d=World.distances(edges,1)
    local far=1
    for i=2,size*size do
        if d[i]>d[far] then far=i end
    end
    local fromFar=World.distances(edges,far)
    local second,best=0,-1
    for i=2,size*size do
        local score=math.min(d[i],fromFar[i])
        if i~=far and score>best then second,best=i,score end
    end
    return {seed=seed,size=size,version=1,key="v1/"..size.."/"..seed,
        edges=edges,distance=d,targets={fleet=far,clinic=second}}
end
return World
