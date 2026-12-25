-- Datos sintéticos para especificaciones offline. No usar como perfil por defecto.
return function()
    return {
        schema=1,rev=0,accounts={["101"]=true,["202"]=true,["303"]=true},
        rooms={
            north={owner="101",width=5,depth=4,limit=12,editors={["303"]=true}},
            south={owner="202",width=5,depth=4,limit=12,editors={}},
        },
        items={
            a={kind="lamp",owner="101",origin="earned",ver=0,pos={house="north",x=1,z=1,q=0}},
            b={kind="desk",owner="202",origin="earned",ver=0},
            c={kind="lamp",owner="101",origin="earned",ver=0},
            d={kind="desk",owner="101",origin="earned",ver=0},
            e={kind="lamp",owner="202",origin="bound",ver=0},
            f={kind="desk",owner="202",origin="earned",ver=0},
        },
        receipts={},trades={}
    }
end
