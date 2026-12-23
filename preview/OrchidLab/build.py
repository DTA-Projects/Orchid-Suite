from builder import archive
from pathlib import Path
import struct,zipfile,configparser,re
name='OrchidLab-3.0.0-alpha.13'
files={'OrchidLab/@Resources/TwinBloom.png':Path('@Resources/TwinBloom.png').read_bytes()}
for rel in ['LICENSE','README.txt','Player/Player.ini','Player/Spectrum.lua','Mixer/Mixer.ini','Mixer/Panel.lua','Mixer/Mixer.ps1','Mixer/OrchidCore.cs','@Resources/Settings.inc','@Resources/Artwork.inc','@Resources/Home.inc','Clock/Clock.ini','Clock/Calendar.lua','Performance/Performance.ini','Performance/Stats.lua','Performance/Sensors.ps1']:
    s=Path(rel).read_text(encoding='utf8').replace('\n','\r\n')
    files['OrchidLab/'+rel]=s.encode('utf-16' if rel.endswith(('.ini','.inc')) else 'utf8')
def parse(rel):
    c=configparser.ConfigParser(interpolation=None,strict=True)
    c.read_string(files['OrchidLab/'+rel].decode('utf-16'))
    return c
p=parse('Player/Player.ini')
m=parse('Mixer/Mixer.ini')
for config,w in [(p,600),(m,520),(parse("Clock/Clock.ini"),360),(parse("Performance/Performance.ini"),440)]:
    assert config['Rainmeter']['SkinWidth']==str(w)
    assert config['Rainmeter']['SkinHeight']==('320' if w>=520 else '220')
    for sec in config.sections():
        if 'meter' in config[sec] and 'x' in config[sec]:
            v=config[sec]
            align=v.get('stringalign','left').lower()
            x,y,width,height=[int(v.get(k,'0')) for k in ('x','y','w','h')]
            if align.startswith('right'): x-=width
            if align.startswith('center'): x-=width/2
            if align.endswith('center'): y-=height/2
            assert 0<=x<=w-width and 0<=y<=int(config['Rainmeter']['SkinHeight'])-height,sec
assert [p['Freq'+str(i)]['BandIdx'] for i in range(48)]==list(map(str,range(48)))
for i in range(1,97): assert ('Shape'+(str(i) if i>1 else '')) in p['Bars']
for i in range(1,6):
    assert m['Hit'+str(i)]['W']=='270'
    assert m['Hit'+str(i)]['H']=='40'
    assert m['Hit'+str(i)]['X']=='134'
    assert 'begin(%d,'%i in m['Hit'+str(i)]['LeftMouseDownAction']
for i in range(1,10): assert 'P'+str(i) in p['Waves']
opts=['[rmskin]','Name=Orchid Lab - Fluent Asymmetric alpha 13','Version=3.0.0.13','Author=DTA-Projects','MinimumRainmeter=5.0','LoadType=Skin',r'Load=OrchidLab\Player\Player.ini',r'VariableFiles=OrchidLab\@Resources\Settings.inc|OrchidLab\@Resources\Artwork.inc|OrchidLab\@Resources\Home.inc','']
payload={'Skins/'+k:v for k,v in files.items()}
payload['RMSKIN.ini']='\r\n'.join(opts).encode('utf-16')
body=archive(payload)
Path(name+'.rmskin').write_bytes(body+struct.pack('<QB7s',len(body),0,b'RMSKIN\0'))
Path(name+'.zip').write_bytes(archive(files))
for ext,items in [('.rmskin',payload),('.zip',files)]:
    path=Path(name+ext)
    if ext=='.rmskin':assert struct.unpack('<QB7s',path.read_bytes()[-16:])==(path.stat().st_size-16,0,b'RMSKIN\0')
    with zipfile.ZipFile(path) as z:
        assert not z.testzip() and set(z.namelist())==set(items)
        for k,v in items.items(): assert z.read(k)==v
    print(path.resolve(), 'verified')
