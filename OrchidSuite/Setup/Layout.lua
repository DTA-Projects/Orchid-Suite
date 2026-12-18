-- Layout in monitor-local logical pixels. Rainmeter applies Windows DPI once.
local root='OrchidSuite\\'
local profiles={'Home','CompactHome','CompactWork','Work'}
local titles={'Home','Compact Home','Compact Work','Work'}
local compactKeys={
    CompactHome={[5]='CompactLinks',[3]='CompactHardware',[1]='CompactMusic',[2]='CompactMixer'},
    CompactWork={[7]='CompactClock',[9]='CompactDesk'}
}
local modes={'Auto','Reserve','Full'}
local limits={'Auto','1280x720','1366x768','1920x1080','2560x1440','3840x2160'}
local strips={'Network','Football','QuickLinks','LogClocks','Focus','Stopwatch','Week','Storage','Trends','Stereo'}
local sizes={100,95,90,85,80,75,70,65,60,55,50}
local panels={'Music','Mixer','Hardware','ClockWeather','Strips','Strips\\Extra','Work\\Clock','Work\\Time','Work\\Desk','Work\\System'}
local labels={'Music','Mixer','Hardware','Clock + weather','Main strip','Extra strip','Clock + weather','Time','Desk','System'}
local sets={Home={1,2,3,4,5,6},CompactHome={5,3,1,2},CompactWork={7,9},Work={7,8,9,10}}
local dimensions={Home={1920,1080},CompactHome={1120,630},CompactWork={1280,720},Work={2560,1440}}
local choices={TaskbarMode=modes,LayoutResolution=limits,WidgetSize=sizes,MainStrip=strips,ExtraStrip=strips}
local prefs,enabled={},{}
local pending
local compactFlags={CompactHome={},CompactWork={}}
local function flags()
    return compactFlags[prefs.LayoutProfile] or enabled
end

local function read(list,value,default)
    for _,item in ipairs(list) do if tostring(item)==value then return item end end
    return default
end

function Initialize()
    for key,list in pairs(choices) do
        prefs[key]=read(list,SKIN:GetVariable(key,''),key=='ExtraStrip' and 'QuickLinks' or list[1])
    end
    local saved=SKIN:GetVariable('LayoutProfile','')
    prefs.LayoutProfile=read(profiles,saved=='Compact' and 'CompactWork' or saved,'Home')
    for i=1,#panels do enabled[i]=SKIN:GetVariable('Panel'..i,i==6 and '0' or '1')=='1' end
    for profile,keys in pairs(compactKeys) do
        for i,key in pairs(keys) do
            local value=SKIN:GetVariable(key,'Inherit')
            if value=='Inherit' then compactFlags[profile][i]=enabled[i]
            else compactFlags[profile][i]=value=='1' end
        end
    end
end

local function paint(id,key,value)
    SKIN:Bang('!SetOption',id,key,tostring(value))
    SKIN:Bang('!UpdateMeter',id)
end

local function status(msg)
    paint('Status','Text',msg)
    SKIN:Bang('!Redraw')
end

local function button(id,label,on)
    paint(id,'Text',label)
    paint(id,'FontColor',SKIN:GetVariable(on and 'SuiteAccent' or 'SuiteSoft'))
    paint(id,'SolidColor',SKIN:GetVariable(on and 'SuiteHover' or 'SuiteButton'))
end

-- Read-only preview. Show disabled slots dimmed so their position is clear.
local previews={
    CompactHome={{5,22,349,652,'Quick Links'},{3,22,373,652,'Hardware'},
                 {1,22,397,361,'Music'},{2,387,397,287,'Mixer'}},
    CompactWork={{7,22,379,263,'Clock + weather'},{9,289,379,385,'Desk'}},
    Work={{7,22,379,130,'Clock'},{8,156,379,190,'Time'},
          {9,350,379,190,'Desk'},{10,544,379,130,'System'}}
}
local function preview(name,active)
    for slot=1,4 do
        local id='Preview'..slot
        local cell=previews[name] and previews[name][slot]
        if cell then
            local on=active[cell[1]]
            paint(id,'X',cell[2]+math.floor(cell[4]/2))
            paint(id,'Y',cell[3])
            paint(id,'W',cell[4])
            paint(id,'H',name=='CompactHome' and 21 or 48)
            paint(id,'Text',cell[5]..(on and '' or ' (off)'))
            paint(id,'FontColor',SKIN:GetVariable(on and 'SuiteText' or 'SuiteDim'))
            paint(id,'SolidColor',SKIN:GetVariable(on and 'SuiteHover' or 'SuiteInset'))
            SKIN:Bang('!ShowMeter',id)
        else SKIN:Bang('!HideMeter',id) end
    end
end

function render()
    local name=prefs.LayoutProfile
    for i,p in ipairs(profiles) do button('Profile'..i,titles[i],p==name) end
    for i,m in ipairs(modes) do button('Mode'..i,({'Auto','Reserve space','Full display'})[i],prefs.TaskbarMode==m) end
    paint('ModeHelp','Text',({
        Auto='Uses the Windows work area on this monitor, including any reserved edges.',
        Reserve='Keeps at least 48 logical pixels free at the bottom, even with auto-hide.',
        Full='Uses the entire monitor. A visible taskbar may cover the bottom row.'
    })[prefs.TaskbarMode])
    paint('Resolution','Text','Resolution   /   '..prefs.LayoutResolution)
    paint('Size','Text','Widget size   /   '..prefs.WidgetSize..'%')
    local active=flags()
    for slot=1,6 do
        local id='Slot'..slot
        local i=sets[name][slot]
        if i then
            SKIN:Bang('!ShowMeter',id)
            local cols=name=='Home' and 3 or #sets[name]
            local width=660/cols-8
            paint(id,'W',width)
            paint(id,'X',22+(slot-1)%cols*(width+8)+math.floor(width/2))
            paint(id,'Y',315+math.floor((slot-1)/cols)*41)
            local label=name=='CompactHome' and i==5 and 'Quick Links' or labels[i]
            button(id,(active[i] and '+   ' or '-   ')..label,active[i])
        else SKIN:Bang('!HideMeter',id) end
    end
    for _,id in ipairs({'MainStrip','ExtraStrip'}) do
        SKIN:Bang(name=='Home' and '!ShowMeter' or '!HideMeter',id)
        paint(id,'Text',(id=='MainStrip' and 'Main' or 'Extra')..'   /   '..prefs[id])
    end
    preview(name,active)
    if name=='Home' or name=='CompactHome' then
        status('Mixer and Hardware run local PowerShell helpers. Review them before applying.')
    elseif name=='CompactWork' then
        status('Desk uses Work links. Clock and Desk need no PowerShell helpers.')
    else status('Work uses the Work links tab and runs without PowerShell helpers.') end
end

-- The guide never activates widgets. Apply is the only step that saves a layout.
function pick(i)
    if pending then return end
    if i then prefs.LayoutProfile=profiles[i] end
    for n,name in ipairs(profiles) do
        button('Choice'..n,titles[n],prefs.LayoutProfile==name)
        if prefs.LayoutProfile==name then paint('WelcomeReviewButton','Text','Review '..titles[n]..' layout') end
    end
    local home=prefs.LayoutProfile=='Home' or prefs.LayoutProfile=='CompactHome'
    paint('WelcomeNote','Text',home and 'Hardware and Mixer use local PowerShell helpers. You can disable them before applying.'
        or 'These widgets run without PowerShell. Desk uses the Work links tab.')
    SKIN:Bang('!Redraw')
end

function welcome()
    if pending then return end
    SKIN:Bang('!HideMeterGroup','Controls')
    SKIN:Bang('!ShowMeterGroup','Welcome')
    pick()
end

function dismissGuide()
    SKIN:Bang('!DeactivateConfig')
end

function review()
    SKIN:Bang('!HideMeterGroup','Welcome')
    SKIN:Bang('!ShowMeterGroup','Controls')
    render()
end

function start()
    if SKIN:GetVariable('SetupComplete','0')=='1' then render() else welcome() end
end

function selectProfile(i)
    if pending then return end
    prefs.LayoutProfile=profiles[i]
    render()
end

function taskbar(i)
    if pending then return end
    prefs.TaskbarMode=modes[i]
    render()
end

function cycle(key,direction)
    if pending then return end
    local list=choices[key]
    for i,value in ipairs(list) do
        if prefs[key]==value then prefs[key]=list[(i-1+direction)%#list+1] break end
    end
    render()
end

function toggle(slot)
    if pending then return end
    local i=sets[prefs.LayoutProfile][slot]
    local active=flags()
    if i then active[i]=not active[i] end
    render()
end

-- A taskbar moves the bottom edge, without shrinking all widgets for a short bar.
-- Only the width of the usable area and the available panel height constrain fit.
function geometry(name,mode,resolution,size,dpi,w,h,wx,wy,ww,wh,flags)
    if dpi<=0 or w<=0 or h<=0 then return end
    local x,y,right,bottom=0,0,w,h
    if mode~='Full' then
        x,y=math.max(0,wx),math.max(0,wy)
        right,bottom=math.min(w,wx+ww),math.min(h,wy+wh)
        if mode=='Reserve' then bottom=math.min(bottom,h-48) end
    end
    local frame=dimensions[name]
    local width,height=frame[1],frame[2]
    local viewW,viewH=resolution:match('^(%d+)x(%d+)$')
    local fit=math.min((right-x)/width,h/height)
    -- Compact layouts can shrink to fit. Cap before applying the user's size.
    if name=='CompactHome' or name=='CompactWork' then fit=math.min(fit,1) end
    if viewW then fit=math.min(fit,tonumber(viewW)/dpi/width,tonumber(viewH)/dpi/height) end
    local coords={}
    local depth=0
    local function add(i,left,up)
        if flags[i] then
            coords[i]={left,up}
            depth=math.max(depth,up)
        end
    end
    if name=='Home' then
        add(1,0,220)
        add(2,624,220)
        add(4,1120,180)
        local row=(flags[1] or flags[2]) and 220 or 0
        for _,i in ipairs({3,5,6}) do
            if flags[i] then row=row+50 add(i,0,row) end
        end
    elseif name=='CompactHome' then
        local row=(flags[1] or flags[2]) and 220 or 0
        add(1,flags[2] and 0 or 248,220)
        add(2,flags[1] and 624 or 312,220)
        if flags[3] then row=row+50 add(3,0,row) end
        add(5,0,row+50)
    elseif name=='CompactWork' then
        add(7,flags[9] and 0 or 380,240)
        add(9,flags[7] and 520 or 260,240)
    else
        add(7,0,240)
        add(8,520,240)
        add(9,1280,240)
        add(10,2040,240)
    end
    if depth==0 then return end
    -- Rainmeter stores zoom in whole percentages. Fit down and center any remainder.
    local percent=math.floor(math.min(500,fit*size,(bottom-y)*100/depth)+0.000001)
    if percent<10 then return end
    local scale=percent/100
    local start=x+math.floor((right-x-width*scale)/2+0.000001)
    for i,v in pairs(coords) do
        v[1]=start+math.floor(v[1]*scale+0.5)
        v[2]=bottom-math.ceil(v[2]*scale-0.000001)
    end
    return coords,percent,bottom-math.ceil(depth*scale-0.000001)
end

function apply(display,device,dpi,w,h,x,y,wx,wy,ww,wh)
    if pending then return end
    if display<1 or device<1 then status('Move Setup fully onto the target monitor and retry.') return end
    local coords,percent,top=geometry(prefs.LayoutProfile,prefs.TaskbarMode,prefs.LayoutResolution,
        prefs.WidgetSize,dpi,w,h,wx-x,wy-y,ww,wh,flags())
    if not coords then status('Select at least one widget and check your display size.') return end
    local path=SKIN:GetVariable('SuiteSettings')
    SKIN:Bang('!WriteKeyValue','Variables','SetupComplete','1',path)
    for k,v in pairs(prefs) do SKIN:Bang('!WriteKeyValue','Variables',k,tostring(v),path) end
    for profile,keys in pairs(compactKeys) do
        for i,key in pairs(keys) do
            SKIN:Bang('!WriteKeyValue','Variables',key,compactFlags[profile][i] and '1' or '0',path)
        end
    end
    for i,folder in ipairs(panels) do
        SKIN:Bang('!WriteKeyValue','Variables','Panel'..i,enabled[i] and '1' or '0',path)
        if coords[i] then
            local file=folder:match('[^\\]+$')
            if i==5 then file=prefs.LayoutProfile=='CompactHome' and 'QuickLinks' or prefs.MainStrip
            elseif i==6 then file=prefs.ExtraStrip end
            SKIN:Bang('!ActivateConfig',root..folder,file..'.ini')
        else SKIN:Bang('!DeactivateConfig',root..folder) end
    end
    pending={points=coords,percent=percent,device=device,display=display,top=top,wait=2}
    status('Positioning widgets on display '..display..' ...')
end

function Update()
    if pending then
        local job=pending
        job.wait=job.wait-1
        if job.wait<=0 then
            for i,pos in pairs(job.points) do
                local cfg=root..panels[i]
                SKIN:Bang('!SetZoomFactor',tostring(job.percent/100),cfg)
                SKIN:Bang('!SetWindowPosition',pos[1]..'@'..job.device,pos[2]..'@'..job.device,'0','0',cfg)
            end
            pending=nil
            status('Display '..job.display..'   /   Zoom '..job.percent..'%   /   Dashboard starts at Y '..job.top..' (logical pixels)')
        end
    end
    return 0
end
