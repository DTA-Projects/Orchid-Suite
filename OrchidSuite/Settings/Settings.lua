-- Only fixed control IDs reach Lua source. Field text arrives through a variable.
local draft = {}
local themes = {'Orchid','Dark','Glacier','Ember'}
local switches = {
    HideTooltips={'Shown','Hidden'},
    WeatherOff={'Enabled','Off'},
    AutoDetectGames={'Manual','Automatic'}
}

local function current(key)
    return draft[key] or SKIN:GetVariable(key,'')
end

local function option(id,key,value)
    SKIN:Bang('!SetOption',id,key,value)
    SKIN:Bang('!UpdateMeter',id)
end

local function status(text)
    option('Notice','Text',text)
    SKIN:Bang('!Redraw')
end

local function highlight(id,active)
    option(id,'SolidColor',SKIN:GetVariable(active and 'SuiteHover' or 'SuiteButton'))
    option(id,'FontColor',SKIN:GetVariable(active and 'SuiteAccent' or 'SuiteText'))
end

function page(n)
    for i=1,4 do
        SKIN:Bang(i==n and '!ShowMeterGroup' or '!HideMeterGroup','Page'..i)
        highlight('Tab'..i,i==n)
    end
    SKIN:Bang('!Redraw')
end

function preview()
    for i,name in ipairs(themes) do highlight('Theme'..i,name==current('Theme')) end
    for key,labels in pairs(switches) do
        option('Pick'..key,'Text',labels[current(key)=='1' and 2 or 1])
    end
    local count=0
    for _ in pairs(draft) do count=count+1 end
    status(count==0 and 'No pending changes' or 'Pending changes  /  '..count)
end

local function stage(key,value)
    if value==SKIN:GetVariable(key,'') then draft[key]=nil else draft[key]=value end
    preview()
end

function choose(i)
    stage('Theme',themes[i])
end

function flip(key)
    stage(key,current(key)=='1' and '0' or '1')
end

function edit(key)
    local value=SKIN:GetVariable('OrchidEntry',''):match('^%s*(.-)%s*$')
    if key=='DriveLetter' then value=value:upper():gsub('^(%a)$','%1:') end
    stage(key,value)
end

local function validate()
    for key,value in pairs(draft) do
        if value:find('[%c"%[%]#]') then return 'Unsupported character in '..key end
        if key:match('Link%d$') and value~='' then
            local lower=value:lower()
            if (lower:match('^https?:') and not lower:match('^https?://[^/%s]+')) or
                lower:match('^javascript:') or lower:match('^data:') or
                not (value:match('^%a[%w+.-]*:') or value:sub(1,2)=='\\\\' or value:match('^[%w._-]+_[%w]+![%w._-]+$')) then
                return 'Check destination in '..key
            end
        end
    end
    if current('WeatherOff')=='0' or draft.Latitude or draft.Longitude then
        local lat,lon=tonumber(current('Latitude')),tonumber(current('Longitude'))
        if not lat or math.abs(lat)>90 then return 'Latitude must be between -90 and 90' end
        if not lon or math.abs(lon)>180 then return 'Longitude must be between -180 and 180' end
        if current('WeatherOff')=='0' and current('City')=='' then return 'Enter a city for weather' end
    end
    if draft.DriveLetter and not draft.DriveLetter:match('^%a:$') then return 'Use a drive letter such as C:' end
    if draft.FocusMinutes then
        local n=tonumber(draft.FocusMinutes)
        if not n or n<1 or n>999 or n%1~=0 then return 'Focus duration must be 1 to 999 minutes' end
    end
    if draft.MixerApp1 or draft.MixerApp2 or draft.MixerApp3 then
        local seen={}
        for i=1,3 do
            local app=current('MixerApp'..i):lower():gsub('%.exe$','')
            if app=='' or app:find('[/\\:,]') then return 'Enter a process name for mixer '..i end
            if seen[app] then return 'Choose three different mixer apps' end
            seen[app]=true
        end
    end
end

function apply()
    if not next(draft) then status('No changes to apply') return end
    local problem=validate()
    if problem then status(problem) return end
    local path=SKIN:GetVariable('SuiteSettings')
    for key,value in pairs(draft) do
        SKIN:Bang('!WriteKeyValue','Variables',key,value,path)
    end
    SKIN:Bang('!RefreshApp')
end

function Update()
    return 0
end
