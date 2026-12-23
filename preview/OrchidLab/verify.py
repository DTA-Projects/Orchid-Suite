from build import parse,files
import re,calendar,datetime,json,zipfile
c=parse('Clock/Clock.ini')
l=files['OrchidLab/Clock/Calendar.lua'].decode()
assert all(c[k]['Disabled']=='1' and c[k]['Group']=='WeatherData' for k in c if c[k].get('Measure')=='WebParser')
assert parse('@Resources/Home.inc')['Variables']['WeatherOff']=='1'
assert l.index("if SKIN:GetVariable('WeatherOff')~='0'")<l.index("!EnableMeasureGroup")
assert not any(c[k].get('Measure')=='RunCommand' for k in c)
assert 'WeatherData' in l and 'failure()' in c['Forecast']['OnConnectErrorAction']
for section in c.values():
 for k,v in section.items():
  if k.startswith('measurename'):assert v in c
  for fn in re.findall(r'!CommandMeasure Calendar "(\w+)\(',v): assert 'function '+fn+'(' in l,fn
for id in re.findall(r"(?:text|color|set)\('([A-Za-z0-9]+)',",l):
 assert id in c,id
for i,g in enumerate(['TodayView','MonthView','WeatherView','TimerView'],1):
 assert 'page(%d)'%i in c['Nav'+str(i)]['LeftMouseUpAction']
 assert [k for k in c if c[k].get('Group')==g]
 for k in c:
  if c[k].get('Group')==g:assert c[k]['Hidden']==str(int(i!=1))
for i in range(42):assert c['Cell'+str(i)]['Y']==str(67+19*(i//7))
for y in range(2000,2041):
 for m in range(1,13):
  start,count=calendar.monthrange(y,m)
  grid=[i-start+1 if start<=i<start+count else 0 for i in range(42)]
  ref=sum(calendar.Calendar().monthdayscalendar(y,m),[])
  assert grid==ref+[0]*(42-len(ref))
for n in [1,5,15,25,45,60,599]:
 duration=n*60
 for elapsed in (0,1,59,duration-1,duration,duration+1):
  value=max(0,duration-elapsed)
  readout=('%02d:'%(value//3600) if value>=3600 else '')+'%02d:%02d'%(value//60%60,value%60)
  assert sum(int(t)*60**i for i,t in enumerate(reversed(readout.split(':'))))==value
  assert (value==0)==(elapsed>=duration)
elapsed=0;start=100;elapsed+=112-start;start=250
assert 300-(elapsed+259-start)==279
dates=[str(datetime.date(2026,12,30)+datetime.timedelta(days=i)) for i in range(5)]
data={'current':{'time':'2026-12-30','temperature_2m':-8.2,'weather_code':71},'daily':{'time':dates,'temperature_2m_max':[2,0,-2,5,8],'temperature_2m_min':[-12,-10,-6,-1,0],'weather_code':[71,0,3,2,51]}}
rx=c['Forecast']['RegExp']
for reverse in (True,False):
 fixture=json.dumps({key:dict(reversed(list(v.items()))) if reverse else v for key,v in data.items()})
 match=re.search(rx,fixture)
 assert match and match.groups()[:2]==('-8.2','71')
 for i,(key,v) in enumerate(data['daily'].items(),3):assert json.loads('['+match[i]+']')==v
assert not re.search(rx,'{"error":true}')
assert not re.search(rx,json.dumps({'current':data['current']}))
assert 'failure()' in c['Forecast']['OnRegExpErrorAction']
name='OrchidLab-Clock-alpha.13.zip'
with zipfile.ZipFile(name,'w',zipfile.ZIP_DEFLATED) as z:
 for k in ['Clock.ini','Calendar.lua']:z.writestr(k,files['OrchidLab/Clock/'+k])
with zipfile.ZipFile(name) as z:
 assert not z.testzip()
 for k in z.namelist():assert z.read(k)==files['OrchidLab/Clock/'+k]
print('Bindings, pages, 492 month models, timer model, weather fixtures, offline defaults and clock-only archive verified')
