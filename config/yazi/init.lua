-- Always show full date and time in mtime/btime linemodes
function Linemode:mtime()
    local time = math.floor(self._file.cha.mtime or 0)
    if time == 0 then
        return ""
    end
    return os.date("%Y.%m.%d %H:%M:%S", time)
end

function Linemode:btime()
    local time = math.floor(self._file.cha.btime or 0)
    if time == 0 then
        return ""
    end
    return os.date("%Y.%m.%d %H:%M:%S", time)
end
