-- Read the setting by slot. Never insert the destination into Lua source.
local function trim(s)
    return s:match('^%s*(.-)%s*$')
end

local function action(value)
    local target = trim(value)
    if target:match('^".*"$') then target = trim(target:sub(2, -2)) end
    -- A setting is one destination, not a list of Rainmeter commands.
    if target == '' or target:find('["%c%[%]]') then return nil end

    local lower = target:lower()
    local prefix = 'shell:appsfolder\\'
    local id
    if lower:sub(1, #prefix) == prefix then
        id = target:sub(#prefix + 1)
    elseif lower:sub(1, 6) == 'appid:' then
        id = trim(target:sub(7))
    elseif target:match('^[%w%.%-_]+_[%w]+![%w%.%-_]+$') then
        id = target
    end
    if id then
        if id == '' or id:find('[:/\\]') then return nil end
        return '["explorer.exe" "shell:AppsFolder\\' .. id .. '"]'
    end

    -- Let Windows choose the handler for URLs, registered URIs and paths.
    local path = target:match('^%a:[/\\]') or target:sub(1,2) == '\\\\'
    local uri = target:match('^[%a][%w+%.%-]*:') and not target:match('^%a:')
    if lower:match('^https?:') and not lower:match('^https?://[^/%s]+') then return nil end
    if lower:match('^javascript:') or lower:match('^data:') then return nil end
    if not path and not uri then return nil end
    return '["' .. target .. '"]'
end

function launch(slot)
    if slot < 1 or slot > 6 or slot ~= math.floor(slot) then return end
    local key = SELF:GetOption('LinkPrefix') .. slot
    local value = SKIN:GetVariable(key, '')
    if trim(value) == '' then return end
    local command = action(value)
    if command then
        SKIN:Bang(command)
    else
        SKIN:Bang('!Log', 'Check ' .. key .. ' in Orchid Suite settings.', 'Warning')
    end
end

function Update()
    return 0
end
