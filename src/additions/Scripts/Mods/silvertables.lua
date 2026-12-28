-- Silver Tables 1.1.0. Loaded by the stock KCD II mod initializer.
-- No save globals or timers. Every fill reconciles against actual holdings.
SilverTables = {}
local ST = SilverTables
local coin = "5ef63059-322e-4e1b-abe8-926e100c770e"
local roster={
    ["ttkc_woman_13"]={bank=750,site={x=2329.319,y=2080.849,z=111.2174},dice={{"aa0b6bc8-e7f6-4777-b931-1ae81d7ef8da",1},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",2},{"ba357fbc-ba9b-46d1-a743-b31842cd9fd4",2},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}}},
    ["ttac_man_11"]={bank=1250,site={x=2002.286,y=2530.613,z=120.088},dice={{"3844bfed-e66b-4e97-bea4-4bf84d90ae82",3},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}}},
    ["tzel_man_8"]={bank=2750,site={x=1653.889,y=2152.461,z=35.94405},dice={{"4ede7cfe-e698-4917-a092-a01d8ac3646f",2},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"bd819743-3e32-474e-8333-bebe92b16e98",2}}},
    ["kgru_man_75"]={bank=1200,site={x=3194.242,y=2165.325,z=94.91135},dice={{"11834cfd-bd67-41d8-8fe7-503f5076fa1d",3},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}}},
    ["kgru_man_76"]={bank=1800,site={x=3197.784,y=2169.308,z=94.91135},dice={{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",4},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}}},
    ["kkut_additive_man_230"]={bank=3000,site={x=3050.395,y=718.3293,z=51.18851},dice={{"4ede7cfe-e698-4917-a092-a01d8ac3646f",3},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"bd819743-3e32-474e-8333-bebe92b16e98",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}}},
    ["kkut_woman_19"]={bank=3500,site={x=3142.223,y=639.4109,z=53.39703},dice={{"ba357fbc-ba9b-46d1-a743-b31842cd9fd4",2},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"bd819743-3e32-474e-8333-bebe92b16e98",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1}}},
    ["kkut_man_349"]={bank=5500,site={x=3242.401,y=751.8981,z=53.03992},dice={{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",3},{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"8895b262-ddfb-4392-a784-eee616798c96",1}}},
    ["kkut_additive_man_106"]={bank=3750,site={x=3094.56,y=872.9987,z=57.6296},dice={{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",3},{"bd819743-3e32-474e-8333-bebe92b16e98",1},{"4ede7cfe-e698-4917-a092-a01d8ac3646f",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1}}},
    ["kkut_additive_man_172"]={bank=6500,site={x=3099.595,y=871.3949,z=61.12495},dice={{"bd819743-3e32-474e-8333-bebe92b16e98",3},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2},{"8895b262-ddfb-4392-a784-eee616798c96",1}}},
    ["ttkc_man_16"]={bank=350,dice={{"329d2697-b6d2-452d-9ba9-09649a607740",2},{"4306e2d9-f09b-444a-b05d-79c55449ef46",1},{"4ede7cfe-e698-4917-a092-a01d8ac3646f",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1}}},
    ["tzel_rowdy_3"]={bank=350,dice={{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"4ede7cfe-e698-4917-a092-a01d8ac3646f",2},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}}},
    ["ttac_woman_5"]={bank=350,dice={{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",3},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",2},{"bd819743-3e32-474e-8333-bebe92b16e98",1}}},
    ["kkut_man_122"]={bank=350,dice={{"8895b262-ddfb-4392-a784-eee616798c96",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",2}}},
    ["kkut_man_39"]={bank=350,dice={{"ba357fbc-ba9b-46d1-a743-b31842cd9fd4",2},{"4ede7cfe-e698-4917-a092-a01d8ac3646f",2},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",2}}},
    ["kkut_additive_man_62"]={bank=350,dice={{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2},{"3844bfed-e66b-4e97-bea4-4bf84d90ae82",4}}},
    ["kkut_additive_man_30"]={bank=350,dice={{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2},{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"8895b262-ddfb-4392-a784-eee616798c96",2}}},
    ["kkut_man_236"]={bank=350,dice={{"b43b8e5b-4891-48ce-a39f-143956862c96",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2},{"8ee58bb4-d928-4caf-9246-9a4706299543",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",2}}},
    ["kmis_woman_34"]={bank=350,dice={{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",2},{"b43b8e5b-4891-48ce-a39f-143956862c96",1},{"4306e2d9-f09b-444a-b05d-79c55449ef46",2},{"bd819743-3e32-474e-8333-bebe92b16e98",1}}},
    ["kpri_man_25"]={bank=350,dice={{"75a0739e-fa75-4f99-be68-e1c3ba30d57e",1},{"3844bfed-e66b-4e97-bea4-4bf84d90ae82",3},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2}}},
    ["ksta_man_6"]={bank=350,dice={{"ba357fbc-ba9b-46d1-a743-b31842cd9fd4",2},{"3844bfed-e66b-4e97-bea4-4bf84d90ae82",2},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"bd819743-3e32-474e-8333-bebe92b16e98",1}}},
    ["ksuc_man_57"]={bank=350,dice={{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"23e4412b-10fe-49eb-aba0-734a121cef67",2},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1}}},
}
local souls={
    ["fa6e1ed0-938d-45dd-91c7-c57847c12e48"]="ttkc_woman_13",
    ["f21b01fb-3a28-45ec-b25c-97858519a5bd"]="ttac_man_11",
    ["9ce66165-d10b-41f7-bda0-f75275814cbc"]="tzel_man_8",
    ["d6796b6d-e953-4a33-87e4-d261a679fd85"]="kgru_man_75",
    ["28c07f9d-2ff3-4a2a-a633-ef48789bbde2"]="kgru_man_76",
    ["7d3510e2-0ac0-4f71-b50a-ec79e7d476a6"]="kkut_additive_man_230",
    ["5f45e8f3-7a6f-494a-a97a-509f06a6aa2f"]="kkut_woman_19",
    ["f9fc0d1e-ed5b-430a-9cc9-6d559aa30557"]="kkut_man_349",
    ["ee4476e7-cae8-4c1b-af99-f1779da136c5"]="kkut_additive_man_106",
    ["bda2e7ec-290e-487a-868c-f756cda55bef"]="kkut_additive_man_172",
    ["4977f29a-b914-b3f4-ad64-ad3a13bad188"]="ttkc_man_16",
    ["477f05e5-ebb3-5492-fd64-e05681355782"]="tzel_rowdy_3",
    ["290fa028-a5f7-467a-a87f-fb754a5e6335"]="ttac_woman_5",
    ["3b33c1c6-541a-4d47-85fb-a1472f7ae139"]="kkut_man_122",
    ["46949c1e-a68d-410c-b657-66b6b9a778e4"]="kkut_man_39",
    ["6862d0e9-699b-4485-a481-ce26c1fad428"]="kkut_additive_man_62",
    ["7ac5ab30-f811-480d-b6fd-f64698ed2a27"]="kkut_additive_man_30",
    ["ad262fa7-b484-4013-a0d4-a9bee7cde6b7"]="kkut_man_236",
    ["f16b1707-9ae3-4d8b-be93-91c86f7149bb"]="kmis_woman_34",
    ["a9cb6792-b30f-4af6-af38-687540a9754a"]="kpri_man_25",
    ["8f5ec799-c4c0-40db-8228-f7476d5cdd97"]="ksta_man_6",
    ["6ff68a4e-1485-44e2-a93c-71a7d0caaf20"]="ksuc_man_57",
}
local guests={
    {{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",3},{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1}},
    {{"3844bfed-e66b-4e97-bea4-4bf84d90ae82",3},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",2},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}},
    {{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",3},{"bd819743-3e32-474e-8333-bebe92b16e98",2},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1}},
    {{"4ede7cfe-e698-4917-a092-a01d8ac3646f",3},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1},{"329d2697-b6d2-452d-9ba9-09649a607740",1},{"ba357fbc-ba9b-46d1-a743-b31842cd9fd4",1}},
    {{"8895b262-ddfb-4392-a784-eee616798c96",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",3},{"bd819743-3e32-474e-8333-bebe92b16e98",2}},
    {{"23e4412b-10fe-49eb-aba0-734a121cef67",2},{"4c465f33-a20e-4428-b2f5-09cfc6c4f6d7",1},{"4306e2d9-f09b-444a-b05d-79c55449ef46",1},{"1bd8d5d2-f57e-48c8-8f82-df7ae1ea90d3",1},{"fd2e7345-5584-49d1-a0f9-e69c51d2bdf0",1}},
}
local badges={
    "a16e6c86-2970-4106-a25b-9f4ffa181972",
    "859204c7-683e-4238-97d6-dafcd7aec3ed",
    "6b6575d6-a553-43a3-9ad1-5ccc900e23ad",
    "3b1384f8-36bf-453b-8f17-66fb360a72f9",
    "34a822bc-21b5-4b7f-9088-be794b94d4e3",
    "3acd1712-9ab9-44f1-a0c9-275e89f1b2c3",
    "a16e6c86-2970-4106-a25b-9b4ffa181977",
    "8a88ac39-471b-4088-8826-5a47adf6c16c",
    "b9d08c7e-94cf-48ea-a82e-6abdf8c48b33",
    "b26e6c86-2970-4106-a25b-9e4ffa181979",
    "6d2453f5-e251-4604-ae1e-863322604399",
    "d55221a0-e40c-11ec-8fea-0242ac120002",
}
local function note(message)
    local write = System.LogAlways or System.Log
    if write then write("[Silver Tables 1.1] "..message) end
end
local function safe(f,...)
    if not pcall then return f(...) end
    local ok,value=pcall(f,...)
    if ok then return value end
    note("Skipped "..tostring(value))
end
local function who(npc)
    local name = npc.this and npc.this.name or ""
    if roster[name] then return name end
    if npc.GetName then
        local editorName=npc:GetName()
        if editorName and (roster[editorName] or name=="") then name=editorName end
    end
    local props=npc.Properties
    if props and props.guidSharedSoulId then
        local key=string.lower(tostring(props.guidSharedSoulId)):gsub("[{}]","")
        if souls[key] then return souls[key] end
    end
    return tostring(name)
end
local function count(inv,id)
    return tonumber(inv:GetCountOfClass(id)) or 0
end
local function ensure(inv,id,n)
    local have=count(inv,id)
    if have>=n then return have end
    inv:CreateItem(id,1,n-have)
    local now=count(inv,id)
    if now<n and now>have and id~=coin then
        for i=now+1,n do inv:CreateItem(id,1,1) end
        now=count(inv,id)
    end
    if now<n then note("Item "..id.." reached "..now.." of "..n) end
    return now
end
local function badgesFor(npc)
    if not npc or not npc.inventory then return end
    for _,id in ipairs(badges) do ensure(npc.inventory,id,1) end
end
local function supply(npc,slug,why)
    if not npc or not npc.inventory or npc==player or (player and npc.id and npc.id==player.id) then return end
    slug=slug or who(npc)
    local data=roster[slug]
    local inv=npc.inventory
    local goal=(data and data.bank or 350)*10
    local before=count(inv,coin)
    local after=ensure(inv,coin,goal)
    note(why.." "..slug.." purse "..before.." -> "..after.." target "..goal.." (tenths)")
    safe(badgesFor,npc)
    if player then safe(badgesFor,player) end
    -- Carry each character's own loaded set. Never take a normal, special or quest die away.
    local set
    if data then
        set=data.dice
    else
        local seed=0
        for i=1,#slug do seed=(seed*31+string.byte(slug,i))%997 end
        set=guests[1+(seed%#guests)]
    end
    local actual=0
    for _,pick in ipairs(set) do actual=actual+ensure(inv,pick[1],pick[2]) end
    note(slug.." special dice in set "..actual..", badges checked for both players")
end
local function near(first,second,radius)
    if not first or not second then return false end
    local dx=first.x-second.x
    local dy=first.y-second.y
    local dz=first.z-second.z
    return dx*dx+dy*dy+dz*dz<=radius*radius
end
local function loaded(slug,origin,why)
    local actor=System.GetEntityByName(slug)
    if actor and actor.inventory and near(actor:GetWorldPos(),origin,4) then
        supply(actor,slug,why)
    end
end
local function linked(board,seen)
    if not board.this.id or not XGenAIModule.FindLinks then return end
    local holders=XGenAIModule.FindLinks(board.this.id,"dice_dicePlayer") or {}
    for _,wuid in pairs(holders) do
        local actor=XGenAIModule.GetEntityByWUID(wuid)
        if actor and actor.inventory then
            local slug=who(actor)
            seen[slug]=true
            safe(supply,actor,slug,"board")
        end
    end
end
function ST.board(board,user)
    safe(badgesFor,user)
    local seen={}
    local link=board:GetLink(0)
    if link and link.this then safe(linked,link,seen) end
    local origin=board:GetWorldPos()
    for slug,data in pairs(roster) do
        if not seen[slug] and (not data.site or near(origin,data.site,6)) then
            safe(loaded,slug,origin,"board proximity")
        end
    end
end
function ST.talk(npc)
    if not npc or not npc.inventory or not npc.this or not npc.this.id then return end
    local slug=who(npc)
    local entry=roster[slug]
    if entry and entry.site and near(npc:GetWorldPos(),entry.site,4) then
        supply(npc,slug,"talk at table")
        return
    end
    if not XGenAIModule.FindLinks then return end
    local links=XGenAIModule.FindLinks(npc.this.id,"dice_table")
    if links and next(links) then supply(npc,slug,"talk") end
end
function ST.seated(npc,wuid)
    if wuid then npc=safe(XGenAIModule.GetEntityByWUID,wuid) or npc end
    if npc then safe(supply,npc,nil,"open world dialogue") end
end
function ST.call(f,...) return safe(f,...) end
note("Ready. Both seats, cash, loaded dice and tin/silver/gold badges.")

