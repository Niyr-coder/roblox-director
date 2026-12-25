--!strict
local Atlas = {}
export type Grid = {width:number,height:number,columns:number,rows:number,margin:number,gap:number,frames:number}
local function integer(v:number, min:number)
    assert(v >= min and v % 1 == 0, "invalid atlas value")
end
function Atlas.rect(g:Grid, frame:number):(number,number,number,number)
    for _,v in {g.width,g.height,g.columns,g.rows,g.frames,frame} do integer(v,1) end
    integer(g.margin,0)
    integer(g.gap,0)
    assert(frame <= g.frames and g.frames <= g.columns*g.rows,"invalid frame")
    local i=frame-1
    return g.margin + i%g.columns*(g.width+g.gap),
        g.margin + math.floor(i/g.columns)*(g.height+g.gap), g.width,g.height
end
function Atlas.frameAt(seconds:number, fps:number, count:number):number
    integer(count,1)
    assert(seconds>=0 and seconds<math.huge and fps>0 and fps<math.huge)
    return math.floor(seconds*fps)%count+1
end
return Atlas
