local labels={sniperelite4_dx11='Sniper Elite 4',sniperelite4_dx12='Sniper Elite 4',sniperelite4='Sniper Elite 4',master='Master',spotify='Spotify',discord='Discord',firefox='Firefox',game='Game',javaw='Java',falloutnv='New Vegas', ['minecraft.windows']='Minecraft'}
local function palette() return {SKIN:GetVariable('SuiteGold'),SKIN:GetVariable('SuiteAccent'),SKIN:GetVariable('SuiteShine'),SKIN:GetVariable('SuiteRose'),SKIN:GetVariable('SuiteAlt')} end
local tint
local last,levels,token,drag,seq,path,started = {},{},nil,nil,0,nil,nil
local dim
local function set(id,k,v)
 local key=id..k
 if last[key]~=v then SKIN:Bang('!SetOption',id,k,tostring(v)) last[key]=v end
end
-- Vector marks use the same palette as the slider and survive font changes.
local icons={
 master={'Line 3,8,3,14','Line 7,5,7,17','Line 11,2,11,20','Line 15,6,15,16','Line 19,8,19,14'},
 spotify={'Ellipse 11,11,9','Curve 5,8,17,9,11,5','Curve 6,11,16,12,11,9','Curve 7,14,15,15,11,13'},
 discord={'Rectangle 2,4,18,13,5','Line 6,17,6,20','Line 6,20,10,17','Ellipse 8,10,1,1','Ellipse 14,10,1,1'},
 browser={'Ellipse 11,11,9','Ellipse 11,11,4,9','Line 2,11,20,11'},
 game={'Rectangle 1,5,20,13,5','Line 4,11,10,11','Line 7,8,7,14','Ellipse 14,13,0.8','Ellipse 17,10,0.8'},
 app={'Rectangle 3,3,16,16,3','Line 3,8,19,8','Line 6,5.5,8,5.5'}
}
local iconState={}
local function drawIcon(i,key,color)
 local kind=i==1 and 'master' or i==5 and 'game' or (key=='firefox' or key=='chrome' or key=='msedge' or key=='brave') and 'browser' or key
 local shapes=icons[kind] or icons.app
 if iconState[i]==kind..color then return end
 iconState[i]=kind..color
 for n=1,6 do
  local style=shapes[n] and (shapes[n]..' | StrokeWidth 1.6 | Stroke Color '..color..' | Fill Color 0,0,0,0') or 'Ellipse 11,11,1 | StrokeWidth 0 | Fill Color 0,0,0,0'
  set('Icon'..i,n==1 and 'Shape' or 'Shape'..n,style)
 end
end
local function paint(i)
 local v=levels[i]
 local on=v and v.p>=0
 local color=on and (v.m and SKIN:GetVariable('SuiteDim') or tint[i]) or dim
 local x=math.floor(250*(on and v.p or 0)/100+0.5)
 local id='Rail'..i
 local key=v and v.key or SKIN:GetVariable('MixerApp'..(i-1),'app')
 drawIcon(i,key,color)
 local activity=on and not v.m and v.peak or 0
 set(id,'Shape4','Rectangle 10,30,'..math.max(1,math.floor(2.5*activity))..',2,1 | StrokeWidth 0 | Fill Color '..color..','..(activity>0 and 180 or 0))
 set('Label'..i,'Text',v and (labels[v.key] or v.key:sub(1,12)) or (i==1 and 'Master' or i==5 and 'Game' or SKIN:GetVariable('MixerApp'..(i-1)):sub(1,12)))
 set('Label'..i,'FontColor',on and SKIN:GetVariable('SuiteText') or dim)
 set('Read'..i,'Text',on and (v.m and 'MUTE' or v.p..'%') or '')
 set('Read'..i,'FontColor',color)
 -- Draw the two states with native paths. A separate hit area owns all input.
 set('Audible'..i,'Hidden',on and not v.m and 0 or 1)
 set('Silent'..i,'Hidden',on and v.m and 0 or 1)
 set(id,'Shape2','Rectangle 10,17,'..math.max(1,x)..',6,3 | Fill Color '..color..' | StrokeWidth 0')
 set(id,'Shape3','Ellipse '..(x+10)..',20,'..(on and '8,8' or '4,4')..' | Fill Color '..color..' | StrokeWidth 0')
end
-- Only this skin writes its lease. The companion exits if updates stop.
local lease,session,lastBeat
local function pulse(stop)
 if not lease then return end
 local now=os.time()
 if not stop and now==lastBeat then return end
 local f=io.open(lease,'wb')
 if not f then return end
 f:write(session,' ',stop and '0' or tostring(now))
 f:close()
 lastBeat=now
end
local function attach()
 lease=SKIN:GetVariable('CURRENTPATH')..'OrchidLease.txt'
 local previous=io.open(lease,'rb')
 local n=0
 if previous then
  n=tonumber((previous:read(48) or ''):match('^(%d+)')) or 0
  previous:close()
 end
 session=tostring(n%100000000+1)
 pulse(false)
end
function detach()
 pulse(true)
 lease=nil
end
function Initialize()
 attach()
 tint=palette()
 dim=SKIN:GetVariable('SuiteDim')
 path=SKIN:GetVariable('CURRENTPATH')
 started=os.time()
end
local function offline(msg)
 token=nil
 levels={}
 for i=1,5 do paint(i) end
 set('Status','Text',msg)
end
function Update()
 pulse(false)
 local file=io.open(path..'Levels.txt','rb')
 local line=''
 if file then line=file:read(512) or '' file:close() end
 if line:match('^ERROR') then offline(line:sub(1,36)) return 0 end
 if line=='STARTING' or line=='COMPILING' then
  if os.time()-started>12 then offline(line..' TIMEOUT') else offline(line) end
  return 0
 end
 local stamp,k,rest=line:match('^(%d+) (%x+) (.+)$')
 if not stamp or math.abs(os.time()-tonumber(stamp))>6 then
  if os.time()-started>7 then
   local worker=SKIN:GetMeasure('AudioWorker'):GetValue()
   if not file then offline('NO FILE  /  RUN '..worker)
   elseif line=='' then offline('EMPTY RESPONSE')
   elseif not stamp then offline('FORMAT ERROR')
   else offline('STALE  /  RUN '..worker) end
  end
  return 0
 end
 local entries={}
 local device=rest:match(';([^;]+)$') or 'Windows audio'
 rest=rest:match('^[^;]+') or ''
 for key,val,m in rest:gmatch('([%w_%.%-]+) (%-?%d+) ([01])') do
  entries[#entries+1]={key=key,p=tonumber(val),m=m=='1'}
 end
 local idx=1
 for n in (rest:match('|([%d,]+)$') or ''):gmatch('%d+') do
  if entries[idx] then entries[idx].peak=math.min(100,tonumber(n)) end
  idx=idx+1
 end
 if #entries~=5 then offline('ROW ERROR') return 0 end
 if k~=token then drag=nil end
 token=k
 for i,v in ipairs(entries) do
  local old=levels[i]
  if not old or old.key~=v.key or v.p<0 or (drag~=i and (not old.untilTime or os.time()>=old.untilTime or (v.p==old.p and v.m==old.m))) then
   if old and old.key~=v.key and drag==i then drag=nil end
   levels[i]=v
  end
  paint(i)
 end
 set('Status','Text',device)
 return 1
end

local function send(i,p)
 local v=levels[i]
 if not token or not v or v.p<0 then return end
 local file=io.open(path..'Request.txt','wb')
 if not file then set('Status','Text','WRITE ERROR') return end
 seq=seq+1
 file:write(os.time()..'.'..seq..'|'..token..' '..i..' '..v.key..' '..p..'|end')
 file:close()
 v.untilTime=os.time()+1
 paint(i)
 SKIN:Bang('!UpdateMeter','*')
 SKIN:Bang('!Redraw')
end
function toggle(i)
 if drag then return end
 local v=levels[i]
 if not v or v.p<0 then return end
 v.m=not v.m
 send(i,'mute')
end
function change(i,p)
 local v=levels[i]
 if not v or v.p<0 then return end
 p=math.min(100,math.max(0,math.floor(p+0.5)))
 if p~=v.p then v.p=p send(i,p) end
end
function step(i,d)
 if levels[i] then change(i,levels[i].p+d) end
end
function begin(i,x)
 if not levels[i] or levels[i].p<0 then return end
 drag=i
 change(i,(x-10)*100/250)
 SKIN:Bang('!CommandMeasure','Pointer','Start')
end
function move(x)
 if drag then change(drag,(x-144)*100/250) end
end
function finish()
 drag=nil
 SKIN:Bang('!CommandMeasure','Pointer','Stop')
end

