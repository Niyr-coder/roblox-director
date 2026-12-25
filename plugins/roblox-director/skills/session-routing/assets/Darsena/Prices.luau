--!strict
-- Precio inicial entero. Cada nivel siguiente redondea hacia arriba el precio anterior * P/Q.
-- Dominio limitado para mantener enteros exactos en las multiplicaciones y sumas.
local function integer(x:number,low:number,high:number):boolean
    return type(x)=="number" and x>=low and x<=high and x%1==0
end
local function build(base:number,p:number,q:number,levels:number)
    assert(integer(base,1,1e9) and integer(q,1,1000) and integer(p,q,1000))
    assert(integer(levels,1,10000))
    local sums:{number}={0}
    local cost=base
    for i=1,levels do
        assert(cost<=1e11,"unit_limit")
        sums[i+1]=sums[i]+cost
        cost=math.floor((cost*p+q-1)/q)
    end
    local function quote(owned:number,count:number):number
        assert(integer(owned,0,levels) and integer(count,0,levels-owned))
        return sums[owned+count+1]-sums[owned+1]
    end
    local function maximum(owned:number,wallet:number):(number,number)
        assert(integer(owned,0,levels) and integer(wallet,0,1e15))
        local lo,hi=0,levels-owned
        while lo<hi do
            local mid=math.floor((lo+hi+1)/2)
            if quote(owned,mid)<=wallet then lo=mid else hi=mid-1 end
        end
        return lo,quote(owned,lo)
    end
    return table.freeze({quote=quote,maximum=maximum})
end
return table.freeze({build=build})
