local pages={'TodayView','MonthView','WeatherView','TimerView'}
local tab=1
local dayKey,offset=nil,0
local monthNames={'January','February','March','April','May','June','July','August','September','October','November','December'}
local weekdays={'Sun','Mon','Tue','Wed','Thu','Fri','Sat'}
local cache={}
local function set(id,k,v)
 local tag=id..':'..k
 v=tostring(v)
 if cache[tag]~=v then SKIN:Bang('!SetOption',id,k,v) cache[tag]=v end
end
local function text(id,value) set(id,'Text',value) end
local function color(id,role) set(id,'FontColor',SKIN:GetVariable('Suite'..role)) end
local function draw()
 SKIN:Bang('!UpdateMeter','*')
 SKIN:Bang('!Redraw')
end
local function dateAt(y,m,d)
 return os.date('*t',os.time({year=y,month=m,day=d,hour=12}))
end
local function monthView()
 local now=os.date('*t')
 local first=dateAt(now.year,now.month+offset,1)
 local start=(first.wday+5)%7
 local count=dateAt(first.year,first.month+1,0).day
 text('MonthName',monthNames[first.month]..' '..first.year)
 for i=0,41 do
  local n=i-start+1
  local valid=n>=1 and n<=count
  local current=valid and offset==0 and n==now.day
  local id='Cell'..i
  text(id,valid and n or '')
  color(id,current and 'Accent' or (i%7>=5 and 'Soft' or 'Text'))
  set(id,'StringStyle',current and 'Bold' or 'Normal')
  set(id,'SolidColor',current and '93,43,73,240' or '0,0,0,1')
 end
end
function browse(delta)
 if delta==0 then offset=0 else offset=math.max(-120,math.min(120,offset+delta)) end
 monthView()
 draw()
end
local function week(d)
 local today=(d.wday+5)%7
 set('Highlight','X',22+46*today)
 for i=0,6 do
  local a=dateAt(d.year,d.month,d.day+i-today)
  text('Date'..i,a.day)
  color('Date'..i,i==today and 'Accent' or 'Text')
  set('Date'..i,'StringStyle',i==today and 'Bold' or 'Normal')
 end
 monthView()
end

local duration=25*60
local elapsed,origin=0,nil
local watch,done=false,false
local function tick()
 local used=elapsed+(origin and math.max(0,os.time()-origin) or 0)
 if not watch and used>=duration then
  origin=nil
  elapsed=duration
  done=true
 end
 local n=watch and used or math.max(0,duration-used)
 local value=string.format('%02d:%02d',math.floor(n/60)%60,n%60)
 if n>=3600 then value=string.format('%02d:',math.floor(n/3600))..value end
 text('Readout',value)
 text('Run',done and 'Again' or (origin and 'Pause' or (elapsed>0 and 'Resume' or 'Start')))
 text('Nav4',done and 'Done!' or ((origin or elapsed>0) and value or 'Timer'))
 color('Nav4',done and 'Gold' or ((tab==4 or origin) and 'Accent' or 'Soft'))
 color('Readout',done and 'Gold' or 'Text')
 color('Countdown',watch and 'Soft' or 'Accent')
 color('Stopwatch',watch and 'Accent' or 'Soft')
 for _,id in ipairs({'Plus','Minus','Preset5','Preset15','Preset25','Preset45'}) do
  color(id,(origin or (elapsed>0 and not done)) and 'Dim' or 'Soft')
 end
end
function reset()
 elapsed,origin,done=0,nil,false
 tick()
 draw()
end
function choose(minutes)
 if origin or (elapsed>0 and not done) then return end
 watch=minutes==0
 if minutes>0 then duration=minutes*60 end
 reset()
end
function adjust(step)
 choose(math.max(1,math.min(599,duration/60+step)))
end
function run()
 tick()
 if origin then
  elapsed=elapsed+math.max(0,os.time()-origin)
  origin=nil
 else
  if done then done=false elapsed=0 end
  origin=os.time()
 end
 tick()
 draw()
end
function page(n)
 if not pages[n] then return end
 tab=n
 for i,g in ipairs(pages) do
  SKIN:Bang(i==tab and '!ShowMeterGroup' or '!HideMeterGroup',g)
  color('Nav'..i,i==tab and 'Accent' or 'Soft')
 end
 set('Active','X',27+80*(n-1))
 tick()
 draw()
end

local status='Weather off'
local pending,lastGood,requested
local function problem(message)
 status=message
 text('Sky',message=='Weather off' and 'Set weather  >' or message)
 if message=='Weather off' then text('Place','') end
 text('Temp','')
 text('WeatherState',message)
 for i=1,5 do
  for _,prefix in ipairs({'Day','SkyRow','High','Low'}) do text(prefix..i,'') end
 end
 text('SkyRow3',message)
 if message=='Weather off' or message=='Check location' then
  text('SkyRow2','Edit Home.inc')
  text('SkyRow4','Then apply settings')
 end
end
function failure()
 pending=nil
 lastGood=nil
 problem('Unavailable')
end
function received() pending=true end
local function condition(n)
 if n==0 then return 'Clear' elseif n==1 then return 'Mostly clear' elseif n==2 then return 'Partly cloudy'
 elseif n==3 then return 'Overcast' elseif n<50 then return 'Fog' elseif n<60 then return 'Drizzle'
 elseif n<70 then return 'Rain' elseif n<80 then return 'Snow' elseif n<85 then return 'Showers'
 elseif n<90 then return 'Snow showers' else return 'Storms' end
end
local function read(id) return SKIN:GetMeasure(id):GetStringValue() or '' end
local function daily(id)
 local list={}
 for v in read(id):gmatch('[^,]+') do list[#list+1]=v end
 return list
end
local function degrees(n)
 return string.format('%.0f',n)..string.char(176)
end
local function parseWeather()
 local temp,code=tonumber(read('CurrentTemp')),tonumber(read('CurrentCode'))
 local dates,hi,lo,codes=daily('Dates'),daily('Maxima'),daily('Minima'),daily('Codes')
 if not temp or not code then return failure() end
 for i=1,5 do
  local y,m,d=(dates[i] or ''):match('(%d%d%d%d)%-(%d%d)%-(%d%d)')
  local high,low,c=tonumber(hi[i]),tonumber(lo[i]),tonumber(codes[i])
  if not y or not high or not low or not c then return failure() end
  local date=dateAt(tonumber(y),tonumber(m),tonumber(d))
  text('Day'..i,weekdays[date.wday]..' '..date.day)
  text('SkyRow'..i,condition(c))
  text('High'..i,degrees(high))
  text('Low'..i,degrees(low))
 end
 status='OK'
 lastGood=os.time()
 text('WeatherState',SKIN:GetVariable('Celsius')=='1' and 'High / Low   C' or 'High / Low   F')
 text('Temp',degrees(temp)..(SKIN:GetVariable('Celsius')=='1' and 'C' or 'F'))
 text('Sky',condition(code))
end
local function coord(key,limit)
 local s=SKIN:GetVariable(key) or ''
 if s:match('^%-?%d+%.?%d*$') and tonumber(s) and math.abs(tonumber(s))<=limit then return s end
end
function start()
 if SKIN:GetVariable('Clock24')=='1' then set('Now','Format','%H:%M') SKIN:Bang('!UpdateMeasure','Now') end
 if SKIN:GetVariable('WeatherOff')~='0' then problem('Weather off') return end
 local lat,lon=coord('Latitude',90),coord('Longitude',180)
 if not lat or not lon then problem('Check location') return end
 local unit=SKIN:GetVariable('Celsius')=='1' and 'celsius' or 'fahrenheit'
 local url='https://api.open-meteo.com/v1/forecast?latitude='..lat..'&longitude='..lon
 ..'&current=temperature_2m,weather_code&daily=temperature_2m_max,temperature_2m_min,weather_code'
 ..'&temperature_unit='..unit..'&forecast_days=5&timezone=auto'
 problem('Loading...')
 requested=os.time()
 set('Forecast','URL',url)
 SKIN:Bang('!EnableMeasureGroup','WeatherData')
 SKIN:Bang('!UpdateMeasure','Forecast')
end
function Update()
 local d=os.date('*t')
 local key=d.year*1000+d.yday
 if dayKey~=key then dayKey=key week(d) end
 if pending then pending=nil parseWeather() end
 if status=='Loading...' and os.time()-requested>30 then failure() end
 if lastGood and os.time()-lastGood>1800 then failure() end
 tick()
 return key
end
