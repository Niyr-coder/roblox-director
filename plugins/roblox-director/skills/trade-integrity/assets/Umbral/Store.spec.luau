-- Caso de integración sintético para un entorno con ModuleScripts de prueba.
-- Se prepara en un árbol aislado que contenga Fixture, Store y sus dependencias.
-- Sin acceso a DataStoreService ni Player real. No forma parte del mapa Rojo.
return function(folder)
    local Store=require(folder.Store)
    local state=require(folder.Fixture)()
    local info={}
    function info:GetUserIds() return {101,202,303} end
    function info:GetMetadata() return {catalog=1} end
    local fake={loseReply=true}
    function fake:UpdateAsync(key,transform)
        assert(key=="demo")
        local out,users,meta=transform(state,info)
        if out then
            assert(users[1]==101 and meta.catalog==1)
            state=out
            if self.loseReply then
                self.loseReply=false
                error("simulated_lost_reply")
            end
        end
        return out
    end
    local actor={UserId=101}
    local cmd={id="one",op="store",rev=0,house="north",item="a"}
    local first,status=Store.submit(fake,"demo",actor,cmd)
    assert(not first and status=="uncertain")
    local again,why=Store.submit(fake,"demo",actor,cmd)
    assert(again.id=="one" and why=="replayed" and state.rev==1)
    local bad=table.clone(cmd)
    bad.actor="202"
    local _,reason=Store.submit(fake,"demo",actor,bad)
    assert(reason=="invalid")
end
