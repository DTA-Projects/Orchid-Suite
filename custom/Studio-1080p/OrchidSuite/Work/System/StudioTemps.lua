-- Read the same local sample as the Home hardware strip.
local path, stamp, cpu, gpu
function Initialize()
    path=SKIN:GetVariable('ROOTCONFIGPATH')..'Hardware\\OrchidReadings.txt'
end

local function display(id,value)
    local text=value and (value..string.char(176)..'C') or '--'
    SKIN:Bang('!SetOption',id,'Text',text)
end

function Update()
    local f=io.open(path,'rb')
    if f then
        local line=f:read(120) or ''
        f:close()
        local time,source,ct,gt=line:match('^(%d+) (%a+) [%d%-]+ ([%d%-]+) [%d%-]+ ([%d%-]+)$')
        if time then
            stamp=tonumber(time)
            cpu,gpu=nil,nil
            if source=='AB' or source=='HWiNFO' then
                cpu,gpu=tonumber(ct),tonumber(gt)
            end
        end
    end
    if not stamp or math.abs(os.time()-stamp)>5 then cpu,gpu=nil,nil end
    display('CpuHeat',cpu)
    display('GpuHeat',gpu)
    return 0
end
