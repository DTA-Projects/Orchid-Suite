local cpuLoad,status,lastCpu
local enabled,path,stamp,cpu,gpu,load,provider,lastSource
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

 enabled=SKIN:GetVariable('ReadSensors')=='1'
 if enabled then attach() end
 path=SKIN:GetVariable('CURRENTPATH')..'OrchidReadings.txt'
end
function start()
 if enabled then SKIN:Bang('!RunCommand:Run','Reader') end
end
local function number(s,ceiling)
 local n=tonumber(s)
 if n and n>=0 and n<=ceiling then return n end
end
local function read()
 if not enabled then return end
 local file=io.open(path,'rb')
 if file then
  local line=file:read(160) or ''
  file:close()
  local time,src,c,ct,g,gt=line:match('^(%d+) (%a+) ([%d%-]+) ([%d%-]+) ([%d%-]+) ([%d%-]+)$')
  if time then
   stamp=tonumber(time)
   cpuLoad=nil
   status=src=='DENIED' and 'Denied' or src=='INVALID' and 'Bad data' or 'No sensors'
   cpu,gpu,load,provider=nil,nil,nil,nil
   if src=='AB' or src=='HWiNFO' then
    cpuLoad=number(c,100)
    cpu,gpu,load=number(ct,150),number(gt,150),number(g,100)
    provider=src=='AB' and 'Afterburner' or 'HWiNFO'
   end
  end
 end
 if not stamp or math.abs(os.time()-stamp)>5 then
  cpu,gpu,load,provider=nil,nil,nil,nil
  cpuLoad=nil
  status=stamp and "Stale" or "No data"
 end
end
local function text(id,v) SKIN:Bang('!SetOption',id,'Text',tostring(v)) end
function Update()
 pulse(false)
 read()
 local current=cpuLoad or SKIN:GetMeasure('WinCPU'):GetValue()
 local rounded=math.max(0,math.min(100,math.floor(current+0.5)))
 if rounded~=lastCpu then
  SKIN:Bang('!SetVariable','LiveCpu',tostring(rounded))
  lastCpu=rounded
 end
 local source=provider or (enabled and status or 'Windows')
 if provider and (not cpuLoad or not load) then
  source=provider=='Afterburner' and 'AB + Win' or 'HW + Win'
 end
 if source~=lastSource then text('Source',source) lastSource=source end
 text('CpuTemp',cpu and cpu..string.char(176)..'C' or '--')
 text('GpuTemp',gpu and gpu..string.char(176)..'C' or '--')
 text('GpuLabel',load and 'GPU' or 'Top GPU engine')
 local v=load or SKIN:GetMeasure('Engine'):GetValue()
 return math.max(0,math.min(100,v))
end
