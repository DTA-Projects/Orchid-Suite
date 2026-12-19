-- Positions are monitor-local logical pixels. Rainmeter applies DPI.
local root='OrchidSuite\\'
local row={
    {'Music',560}, {'Mixer',496}, {'Work\\System',432},
    {'Work\\Desk',632}, {'Work\\Clock',440}
}
local pending
local function status(message)
    SKIN:Bang('!SetOption','Status','Text',message)
    SKIN:Bang('!UpdateMeter','Status')
    SKIN:Bang('!Redraw')
end

function apply(display,device,dpi,w,h,x,y,wx,wy,ww,wh)
    if pending then return end
    local left=math.max(0,wx-x)
    local top=math.max(0,wy-y)
    local right=math.min(w,wx-x+ww)
    local bottom=math.min(h,wy-y+wh)
    local percent=math.floor(math.min(500,(right-left)*100/2560,h*100/1440,(bottom-top)*100/240)+0.000001)
    if display<1 or device<1 or dpi<=0 or percent<10 then
        status('Move Studio fully onto a usable display and retry.')
        return
    end
    local scale=percent/100
    for _,folder in ipairs({'Hardware','ClockWeather','Strips','Strips\\Extra','Work\\Time'}) do
        SKIN:Bang('!DeactivateConfig',root..folder)
    end
    for _,panel in ipairs(row) do
        SKIN:Bang('!ActivateConfig',root..panel[1],'Studio.ini')
    end
    pending={device=device,scale=scale,wait=2,
        x=left+math.floor((right-left-2560*scale)/2+0.000001),
        y=bottom-math.ceil(240*scale-0.000001)}
    status('Positioning all five panels...')
end

function Update()
    if not pending then return 0 end
    pending.wait=pending.wait-1
    if pending.wait>0 then return 0 end
    local offset=0
    local suffix='@'..pending.device
    for _,panel in ipairs(row) do
        local cfg=root..panel[1]
        local x=pending.x+math.floor(offset*pending.scale+0.5)
        SKIN:Bang('!SetZoomFactor',tostring(pending.scale),cfg)
        SKIN:Bang('!SetWindowPosition',x..suffix,pending.y..suffix,'0','0',cfg)
        offset=offset+panel[2]
    end
    status('Row starts at Y = '..pending.y..'. You can unload this launcher.')
    pending=nil
    return 0
end
