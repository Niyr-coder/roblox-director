--!strict
-- Synchronous startup. Each start returns its cleanup. No implicit dependencies.
local Services = {}
export type Stop = () -> ()
export type Spec = {needs: {string}, start: () -> Stop}
function Services.order(specs: {[string]: Spec}): {string}
    local marked: {[string]: number} = {}
    local result: {string} = {}
    local names: {string} = {}
    for name in specs do table.insert(names, name) end
    table.sort(names)
    local function visit(name: string)
        if marked[name] == 2 then return end
        assert(marked[name] ~= 1, "cycle: "..name)
        local spec = specs[name]
        assert(spec, "missing: "..name)
        marked[name] = 1
        for _,dep in spec.needs do visit(dep) end
        table.insert(result,name)
        marked[name] = 2
    end
    for _,name in names do visit(name) end
    return result
end
function Services.start(specs: {[string]: Spec}): Stop
    local cleanup: {Stop} = {}
    local stopped = false
    local function stop()
        if stopped then return end
        stopped = true
        local failures = {}
        for i = #cleanup,1,-1 do
            local ok,err = pcall(cleanup[i])
            if not ok then table.insert(failures,tostring(err)) end
        end
        if #failures > 0 then error(table.concat(failures, " / ")) end
    end
    for _,name in Services.order(specs) do
        local ok,undo = pcall(specs[name].start)
        if not ok or type(undo) ~= "function" then
            local closed,reason = pcall(stop)
            error(name.." startup: "..tostring(undo)..(if closed then "" else " rollback: "..tostring(reason)))
        end
        table.insert(cleanup,undo)
    end
    return stop
end
return Services
