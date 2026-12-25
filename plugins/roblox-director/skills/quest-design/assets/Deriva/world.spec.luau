-- Pending. Logical invariants only. No Studio, no external services.
local W=require("./World")
for _,n in {4,5,8,16} do
    for seed=1,64 do
        local a=W.make(seed,n)
        local b=W.make(seed,n)
        local degree=0
        local reachable={[1]=true}
        local frontier={1}
        while #frontier>0 do
            local v=table.remove(frontier)
            local x,z=W.coords(v,n)
            local seen={}
            for _,to in a.edges[v] do
                local u,w=W.coords(to,n)
                assert(math.abs(x-u)+math.abs(z-w)==1)
                assert(not seen[to] and table.find(a.edges[to],v))
                seen[to]=true
                degree+=1
                if not reachable[to] then
                    reachable[to]=true
                    table.insert(frontier,to)
                end
            end
        end
        assert(degree==2*(n*n-1))
        assert(a.targets.fleet~=a.targets.clinic)
        for _,role in {"clinic","fleet"} do
            assert(a.targets[role]>1 and reachable[a.targets[role]])
            assert(a.targets[role]==b.targets[role])
        end
        for v=1,n*n do
            assert(reachable[v] and a.distance[v]<=a.distance[a.targets.fleet])
            assert(table.concat(a.edges[v],",")==table.concat(b.edges[v],","))
        end
    end
end
for _,seed in {0,-1,1.5,2147483647,math.huge} do assert(not pcall(W.make,seed,5)) end
assert(not pcall(W.make,1,3) and not pcall(W.make,1,17))
