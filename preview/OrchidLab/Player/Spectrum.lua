-- Frequency levels are supplied by Rainmeter AudioLevel. No generated signal.
local bands,level,colors={},{},{}
local style,phase,asleep=1,0,false
-- Preserve time constants from the original 33 ms clock at the 16 ms cadence.
local dt=16/33
local decayRef,decayHit=.991^dt,.63^dt
local fall=1-.76^dt
local rise=1-.14^dt
local levelRise,levelFall=1-.36^dt,1-.79^dt
local speed=.018
local smoothHit,amplitude={0,0,0},{0,0,0}
local names={'Aurora','Prism','Silk','Off'}
local function set(m,k,v) SKIN:Bang('!SetOption',m,k,v) end
local function visibility(active)
 SKIN:Bang(active and style==1 and '!ShowMeter' or '!HideMeter','Aurora')
 SKIN:Bang(active and style==3 and '!ShowMeter' or '!HideMeter','Waves')
 SKIN:Bang(active and style==2 and '!ShowMeter' or '!HideMeter','Bars')
end
local preset=2
local function showMode()
 set('Mode','Text',style==1 and ('Aurora / '..({'Soft','Live','Bold'})[preset]) or (names[style]..'  >'))
end
local resting=false
local function selectStyle()
 resting=false
 speed=.018
 for i=1,3 do smoothHit[i]=0 amplitude[i]=0 end
 showMode()
 asleep=true
 visibility(false)
end
-- Read once on refresh. Never use this path for a playing or paused session.
local customCover=false
local function loadIdleCover()
 if SKIN:GetVariable('UseIdleArtwork')~='1' then return false end
 local file=(SKIN:GetVariable('IdleArtwork') or ''):match('^%s*(.-)%s*$')
 file=file:gsub('^"(.*)"$','%1')
 if not file:match('^%a:[/\\]') then return false end
 local ext=file:lower():match('%.(%a+)$')
 if ext~='jpg' and ext~='jpeg' and ext~='png' then return false end
 local handle=io.open(file,'rb')
 if not handle then return false end
 local header=handle:read(8) or ''
 handle:close()
 if ext=='png' then
  if header~='\137PNG\r\n\026\n' then return false end
 elseif header:sub(1,3)~='\255\216\255' then return false end
 set('IdleCover','ImageName',file)
 return true
end
function Initialize()
 style=tonumber(SKIN:GetVariable('Style')) or 1
 if not names[style] then style=1 end
 for i=1,48 do
  bands[i]=SKIN:GetMeasure('Freq'..(i-1))
  level[i]=0
  local u=(i-1)/47
  colors[i]=string.format('%d,%d,%d',155+100*math.min(1,u*2),86+99*u*u,255-124*u)
 end
 selectStyle()
end
function cycle()
 style=style%4+1
 SKIN:Bang('!WriteKeyValue','Variables','Style',tostring(style))
 selectStyle()
end
local function prism()
 for i=1,48 do
  local h=math.max(3,math.floor(level[i]*78))
  local x=23+(i-1)*11.6
  local shape=string.format('Rectangle %.1f,%d,7,%d,3 | Fill Color %s | StrokeWidth 0',x,83-h,h,colors[i])
  set('Bars',i==1 and 'Shape' or 'Shape'..i,shape)
  set('Bars','Shape'..(48+i),string.format('Rectangle %.1f,87,7,%d,2 | Fill Color %s,53 | StrokeWidth 0',x,math.max(2,math.floor(h*.23)),colors[i]))
 end
end
local sin,pi=math.sin,math.pi
local function silk(low,mid,high)
 for j=1,9 do
  local layer=math.floor((j-1)/3)
  local v=((j-1)%3)/2
  local loud=layer==0 and low or (layer==1 and mid or high)
  local shift=j*.22
  local rate=1
  local path={'24,56'}
  local last=56
  for k=1,24 do
   local u=k/24
   local bin=math.min(47,k*2)
   local localEnergy=(level[bin-1]+level[bin]+level[bin+1])/3
   local env=sin(pi*u)^.72
   local a=math.min(1,.59*loud+.31*localEnergy+.1*mid)
   local value=sin(10*u+phase*rate+shift)*.62+sin(17*u-phase*.82+shift)*.27+sin(28*u+phase*1.1)*.11
   local y=56+env*a*(value*48+(v-.5)*7)
   local x=24+k*23
   path[#path+1]=string.format('CurveTo %.1f,%.1f,%d,%.1f',x-11.5,(last+y)/2,x-23,last)
   last=y
  end
  path[#path+1]='LineTo 576,56'
  set('Waves','P'..j,table.concat(path,' | '))
 end
end
-- Aurora follows spectral changes before the smoother used by Silk and Prism.
local fast,ref,hit,prior={0,0,0},{.18,.18,.18},{0,0,0},{}
local gains={.72,1,1.26}
function adjust(d)
 if style~=1 then return end
 preset=math.max(1,math.min(3,preset+d))
 SKIN:Bang('!WriteKeyValue','Variables','Response',tostring(preset))
 showMode()
end
local function edge(y,first,last,step)
 local a=first
 local path={}
 for b=first+step,last,step do
  path[#path+1]=string.format('CurveTo %.1f,%.1f,%d,%.1f',24+23*(a+b)/2,(y[a]+y[b])/2,24+23*a,y[a])
  a=b
 end
 path[#path+1]=string.format('LineTo %d,56',24+23*last)
 return table.concat(path,' | ')
end
local function limit(v) return 56+52*v/(52^4+v^4)^.25 end
local function drawRibbons()
 for b=1,3 do
  local amp=amplitude[b]
  -- Keep the three waves about a third of a turn apart at the centre.
  -- Unlike independent phase multipliers, this drift cannot accumulate.
  local angle=phase+(b-1)*(2*pi/3)+.24*sin(.61*phase+2*b)+.16*smoothHit[b]
  local span=7.2+(b-1)*2.6
  local upper,lower={[0]=56,[24]=56},{[0]=56,[24]=56}
  for k=1,23 do
   local u=k/24
   local env=sin(pi*u)^.44
   local bend=sin(6*u-phase*.8+b)*(.29+.22*smoothHit[b])
   local wave=sin(span*(u-.5)+4.5+angle+bend)+.22*sin((13+2*b)*u-angle+2*b)
   local spread=(7+6*sin((9+1.5*b)*u-angle)+5*smoothHit[b])*amp*env
   local center=43*amp*env*wave
   -- Smooth limiting keeps both edges inside the 112 px drawing area.
   upper[k]=limit(center-spread)
   lower[k]=limit(center+spread)
  end
  local line='24,56 | '..edge(upper,0,24,1)
  set('Aurora','Sheet'..b,line..' | '..edge(lower,24,0,-1)..' | ClosePath 1')
  set('Aurora','Edge'..b,line)
 end
end

-- Match the six-frame Windows media polling cadence. Text stays in a String
-- meter so the title never becomes executable Rainmeter action text.
local previousTitle,previousState,previousCover,lastProgress
local offset,direction,hold,lastX=0,1,90,0
local state,mediaTick=0,0
local function display(id,visible)
 SKIN:Bang(visible and '!ShowMeter' or '!HideMeter',id)
end
local function media()
 if mediaTick==0 then
  if previousState==nil then customCover=loadIdleCover() end
  state=SKIN:GetMeasure('TrackState'):GetValue()
  local title=SKIN:GetMeasure('TrackTitle'):GetStringValue()
  local cover=SKIN:GetMeasure('TrackCover'):GetStringValue()
  local present=state==1 or state==2
  if title~=previousTitle or state~=previousState then
   offset,direction,hold=0,1,90
   previousTitle=title
  end
  if state~=previousState or cover~=previousCover then
   local art=present and cover and cover~=''
   display('Art',art)
   local useCover=not present and customCover
   display('IdleCover',useCover)
   display('ArtBase',art or useCover)
   display('Emblem',not art and not useCover)
   display('Ready',not present)
   display('By',present)
   display('Song',present)
   display('IdleTitle',not present)
   set('Badge','Text',state==1 and 'NOW PLAYING' or (state==2 and 'PAUSED' or 'ORCHID SPECTRUM'))
   set('Disc','Shape','Ellipse 264,134,23 | Fill Color '..(present and '255,137,195' or '129,95,119')..' | StrokeWidth 0')
   for _,id in ipairs({'BtnNext','BtnPrevious'}) do
    set(id,'FontColor',present and '250,242,249' or '148,126,147')
   end
   previousState,previousCover=state,cover
  end
  local progress=present and math.min(100,math.max(0,SKIN:GetMeasure('TrackProgress'):GetValue())) or -1
  if progress~=lastProgress then
   if lastProgress==nil or (progress<0)~=(lastProgress<0) then
    SKIN:Bang(present and '!ShowMeterGroup' or '!HideMeterGroup','Timeline')
   end
   if present then
    local x=7+math.floor(progress*4.06+.5)
    set('Knob','Shape','Ellipse '..x..',7,6 | Fill Color 255,137,195 | StrokeWidth 0')
    set('Knob','Shape2','Ellipse '..x..',7,3 | Fill Color 250,242,249 | StrokeWidth 0')
   end
   lastProgress=progress
  end
 end
 mediaTick=(mediaTick+1)%6
 if hold>0 then hold=hold-1
 elseif state~=0 then
  local distance=math.max(0,SKIN:GetMeter('Song'):GetW()-392)
  if distance>0 then
   offset=math.max(0,math.min(distance,offset+.64*direction))
   if offset==distance or offset==0 then direction=-direction hold=78 end
  else offset=0 end
 end
 local x=-math.floor(offset+.5)
 if x~=lastX then set('Song','X',tostring(x)) lastX=x end
end

-- Only rebuild idle paths every fourth tick. Keep audio and input polling live.
local idle,blend,still,idleFrame=1,1,false,0
local alphaStep=-1
function idleMode(n)
 if n~=1 and n~=2 and n~=3 then return end
 idle=n
 still=false
 SKIN:Bang('!WriteKeyValue','Variables','IdleMode',tostring(idle))
end
local function fade(f)
 local step=math.floor(f*10+.5)
 if step==alphaStep then return end
 alphaStep=step
 local scale=1-.04*step
 local function ink(r,g,b,a) return string.format('%d,%d,%d,%d',r,g,b,math.floor(a*scale+.5)) end
 for i=1,3 do
  set('Aurora','Mist'..i,'0 | '..ink(151,65,255,34+9*i)..' ; 0 | '..ink(255,80,170,48+10*i)..' ; 0.54 | '..ink(255,173,107,33+9*i)..' ; 1')
  set('Aurora','Glow'..i,'0 | '..ink(185,126,255,220)..' ; 0 | '..ink(255,120,200,242)..' ; 0.55 | '..ink(255,205,155,231)..' ; 1')
 end
end
local function rest()
 if idle==3 then
  if not asleep then visibility(false) asleep=true end
  blend=1
  return
 end
 if idle==2 and still and not asleep then return end
 if asleep or not resting then
  SKIN:Bang('!HideMeter','Bars')
  SKIN:Bang('!HideMeter','Waves')
  SKIN:Bang('!ShowMeter','Aurora')
  asleep=false
  resting=true
  idleFrame=0
 end
 blend=math.min(1,blend+1/94)
 speed=speed+.045*(.012-speed)
 if idle==1 or blend<1 then phase=phase+dt*speed end
 idleFrame=(idleFrame+1)%4
 if blend==1 and idleFrame~=1 then return end
 fade(blend)
 for b=1,3 do
  local goal=.30+.035*sin(phase+.9*b)
  amplitude[b]=amplitude[b]+(goal-amplitude[b])*(blend==1 and 1 or .052)
  smoothHit[b]=smoothHit[b]*.92
 end
 drawRibbons()
 still=blend==1
end
local function awaken()
 if resting or asleep then
  visibility(true)
  asleep=false
  resting=false
 end
 still=false
 blend=math.max(0,blend-.085)
 fade(blend)
end


local function aurora()
 local power,flux,top={0,0,0},{0,0,0},{0,0,0}
 local count={13,19,16}
 local peak=0
 for i=1,48 do
  local v=math.max(0,math.min(1,bands[i]:GetValue()))
  local b=i<=13 and 1 or (i<=32 and 2 or 3)
  power[b]=power[b]+v*v
  flux[b]=flux[b]+math.max(0,v-(prior[i] or 0))^2
  prior[i]=v
  top[b]=math.max(top[b],v)
 end
 local drive,accent=0,0
 for b=1,3 do
  local strength=.65*math.sqrt(power[b]/count[b])+.35*top[b]
  -- Follow loud passages quickly, recover sensitivity slowly, leave a floor for noise.
  ref[b]=math.max(.085,ref[b]*decayRef,strength)
  local target=math.min(1,strength/ref[b])
  fast[b]=fast[b]+(target-fast[b])*(target>fast[b] and rise or fall)
  hit[b]=math.max(hit[b]*decayHit,math.min(1,3*math.sqrt(flux[b]/count[b])/ref[b]))
  smoothHit[b]=smoothHit[b]+.42*(hit[b]-smoothHit[b])
  drive=math.max(drive,fast[b])
  accent=math.max(accent,smoothHit[b])
  peak=math.max(peak,top[b])
 end
 if peak<.004 then
  rest()
  return 0
 end
 awaken()
 speed=speed+.18*(.018+.046*drive+.095*accent-speed)
 phase=phase+dt*speed
 for b=1,3 do
  local target=math.min(1.34,gains[preset]*(.70*fast[b]+.20*drive+.39*hit[b]+.05*accent))
  amplitude[b]=amplitude[b]+(target-amplitude[b])*(target>amplitude[b] and .48 or .29)
 end
 drawRibbons()
 return peak
end
local first=true
function Update()
 if first then
  local choice=tonumber(SKIN:GetVariable('Response')) or 2
  if gains[choice] then preset=choice end
  showMode()
  idle=tonumber(SKIN:GetVariable("IdleMode")) or 1
  if idle~=2 and idle~=3 then idle=1 end
  first=false
 end
 media()
 if style==4 then return 0 end
 if state~=1 then
  if not resting then
   for i=1,48 do level[i]=0 prior[i]=0 end
   for b=1,3 do fast[b]=0 hit[b]=0 end
  end
  rest()
  return 0
 end
 if style==1 then return aurora() end
 local peak,low,mid,high=0,0,0,0
 for i=1,48 do
  local raw=math.min(1,math.max(0,bands[i]:GetValue()*1.65))
  local x=level[i]+(raw-level[i])*(raw>level[i] and levelRise or levelFall)
  level[i]=x
  peak=math.max(peak,x)
  if i<=13 then low=low+x elseif i<=32 then mid=mid+x else high=high+x end
 end
 if peak<.008 then
  rest()
  return 0
 end
 awaken()
 phase=phase+dt*(.026+.055*peak)
 if style==2 then prism() else silk(math.sqrt(low/13),math.sqrt(mid/19),math.sqrt(high/16)) end
 return peak
end

-- For 1920 x 1080 at 100% only. Leave the player where the user put it.
function alignHome()
 local x=tonumber(SKIN:GetVariable('CURRENTCONFIGX'))
 local y=tonumber(SKIN:GetVariable('CURRENTCONFIGY'))
 if not x or not y then return end
 local root=SKIN:GetVariable('ROOTCONFIG')..'\\'
 SKIN:Bang('!Move',tostring(x+600),tostring(y),root..'Mixer')
 SKIN:Bang('!Move',tostring(x+1120),tostring(y+100),root..'Performance')
 SKIN:Bang('!Move',tostring(x+1560),tostring(y+100),root..'Clock')
end
