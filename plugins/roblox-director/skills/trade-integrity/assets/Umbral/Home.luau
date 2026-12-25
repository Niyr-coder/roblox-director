local Grid=if script then require(script.Parent.Grid) else require("./Grid")
local function apply(s,c)
    local undo=c.op=="undo"
    local original=undo and s.receipts[c.ref]
    if undo and (not original or not original.change or original.actor~=c.actor) then
        return nil,"history"
    end
    local old=undo and original.change
    local id=if undo then old.item else c.item
    local house=if undo then old.house else c.house
    local item=s.items[id]
    local room=s.rooms[house]
    if not item or not room or item.owner~=room.owner then return nil,"owner" end
    if item.lock then return nil,"reserved" end
    if item.pos and item.pos.house~=house then return nil,"other_room" end
    local owner=c.actor==item.owner
    if not owner and not (room.editors[c.actor] and item.pos) then return nil,"permission" end
    local dest
    if undo then
        if old.afterVer~=item.ver or old.owner~=item.owner then return nil,"changed" end
        dest=old.before
        if not owner and not dest then return nil,"permission" end
    elseif c.op=="store" then
        if not owner or not item.pos then return nil,"cannot_store" end
    elseif c.op=="place" or c.op=="move" then
        if (c.op=="move")~=(item.pos~=nil) then return nil,"location" end
        dest={house=house,x=c.x,z=c.z,q=c.q}
    else return nil,"op" end
    local nextItem=table.clone(item)
    nextItem.ver+=1
    nextItem.pos=dest
    s.items[id]=nextItem
    local ok,why=Grid.validate(s,house)
    if not ok then return nil,why end
    return {change={item=id,house=house,owner=item.owner,afterVer=nextItem.ver,before=item.pos}},"ok"
end
return table.freeze({apply=apply})
