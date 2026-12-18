-- Run from the repository root with lua tests/layout.lua.
local vars={LayoutProfile='Compact',Panel7='0',Panel9='1',MainStrip='Football'}
local loaded,positions={},{}
local shown={}
SKIN={}
function SKIN:GetVariable(key,default) return vars[key] or default or key end
function SKIN:Bang(action,a,b,c,d,e)
    if action=='!ShowMeterGroup' then shown[a]=true end
    if action=='!HideMeterGroup' then shown[a]=false end
    if action=='!WriteKeyValue' then vars[b]=c end
    if action=='!ActivateConfig' then loaded[a]=b end
    if action=='!DeactivateConfig' then loaded[a]=nil end
    if action=='!SetWindowPosition' then positions[e]={a,b} end
end
dofile('OrchidSuite/Setup/Layout.lua')
local function commit()
    apply(2,3,1,1366,768,-1366,0,-1366,0,1366,720)
    Update()
    Update()
end
Initialize()
start()
assert(shown.Welcome and not shown.Controls)
for i=1,4 do
    pick(i)
    assert(not next(loaded) and not vars.SetupComplete and vars.LayoutProfile=='Compact')
end
pick(3)
review()
assert(shown.Controls and not shown.Welcome and not next(loaded) and not vars.SetupComplete)
commit()
assert(vars.SetupComplete=='1')
shown={}
Initialize()
start()
assert(not shown.Welcome)
assert(vars.LayoutProfile=='CompactWork' and vars.CompactClock=='0' and vars.CompactDesk=='1')
assert(loaded['OrchidSuite\\Work\\Desk']=='Desk.ini' and not loaded['OrchidSuite\\Work\\Clock'])
toggle(1)
commit()
assert(vars.CompactClock=='1' and vars.Panel7=='0')
selectProfile(2)
commit()
assert(loaded['OrchidSuite\\Strips']=='QuickLinks.ini' and vars.MainStrip=='Football')
assert(loaded['OrchidSuite\\Hardware'] and loaded['OrchidSuite\\Mixer'] and loaded['OrchidSuite\\Music'])
assert(not loaded['OrchidSuite\\Work\\Desk'])
toggle(4)
commit()
assert(vars.CompactMixer=='0' and vars.Panel2=='1')
assert(positions['OrchidSuite\\Music'][1]:match('@3$'))
selectProfile(1)
commit()
assert(loaded['OrchidSuite\\Mixer'] and loaded['OrchidSuite\\Strips']=='Football.ini')
selectProfile(4)
commit()
assert(not loaded['OrchidSuite\\Work\\Clock'] and loaded['OrchidSuite\\Work\\System'])
assert(not loaded['OrchidSuite\\Hardware'] and not loaded['OrchidSuite\\Mixer'])

local sizes={{624,220},{496,220},{1120,50},{800,180},{1120,50},{1120,50},
             {520,240},{760,240},{760,240},{520,240}}
for name,ids in pairs({CompactHome={1,2,3,5},CompactWork={7,9}}) do
    for mask=0,2^#ids-1 do
        local flags={}
        for j,id in ipairs(ids) do flags[id]=math.floor(mask/2^(j-1))%2==1 end
        for _,screen in ipairs({{1366,768,1},{1920,1080,1},{2560,1440,1.5}}) do
            local w,h,dpi=screen[1],screen[2],screen[3]
            for _,bar in ipairs({0,48,80}) do
                local pos,percent=geometry(name,'Auto','Auto',100,dpi,w,h,0,0,w,h-bar,flags)
                assert((pos==nil)==(mask==0))
                for _,id in ipairs(ids) do
                    local point=pos and pos[id]
                    assert((point~=nil)==flags[id])
                    if point then
                        assert(point[1]>=0 and point[2]>=0)
                        assert(point[1]+math.floor(sizes[id][1]*percent/100+0.5)<=w)
                        assert(point[2]+math.floor(sizes[id][2]*percent/100+0.5)<=h-bar)
                    end
                end
            end
        end
    end
end
-- Compact layouts retain native size on roomy displays. Smaller screens and
-- manual size reductions still scale down, independently of Windows DPI.
local all={true,true,true,true,true,false,true,true,true,true}
local function check(name,w,h,dpi,size,zoom,x,y,id,bar)
    local points,p,top=geometry(name,'Auto','Auto',size,dpi,w,h,0,0,w,h-(bar or 0),all)
    assert(p==zoom and points[id][1]==x and top==y,name..' unexpected scale or position')
end
check('CompactHome',1920,1080,1,100,100,400,760,5)
check('CompactWork',1920,1080,1,100,100,320,840,7)
check('CompactHome',1920,1080,1,60,60,624,888,5)
check('CompactWork',1920,1080,1,75,75,480,900,7)
check('CompactHome',1366,768,1,100,100,123,400,5,48)
check('CompactWork',1366,768,1,100,100,43,480,7,48)
check('CompactHome',2560,1440,1.5,100,100,720,1120,5)
check('CompactWork',2560,1440,1.5,100,100,640,1200,7)
check('CompactWork',1024,576,1,100,80,0,384,7)
check('Home',3840,2160,1,100,200,0,1520,5)
check('Work',3840,2160,1,100,150,0,1800,7)
print('Layout checks passed')
