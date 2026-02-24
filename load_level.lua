notesClass = require ("notesClass")

note_table={id=0, x=0, hitTime=0, speed=0, column=0}

-- used to create tokens from each of the lines. Will be used in several instances through load_level and new_note
function tokeniser(s, split)
    split = split or '%s'
    local t={}
    local i=1
    for str in string.gmatch(s, '([^'..split..']+)') do 
        t[i] = str
        i=i+1
    end
    return t
end

function find_info(r)
    --r = tonumber(r)
    if r == 1 then
        return ("MIN")
    elseif r == 7 then 
        return ("SONG") 
    elseif r==0 then
        return("TEST")
    end
end

function load_chart(BMP_ID, DIF_NAME, REQ_INFO)
    NAME=DIF_NAME ..".osu"
    ID=BMP_ID.."/"
    local HitObjects, TimingPoints, Difficulty, Editor, General, speed, iterator = false, false, false, false, false, 1, 1
    REQUIRED = find_info(REQ_INFO)
    for line in love.filesystem.lines(ID..NAME) do
        if (line == "[HitObjects]" or HitObjects) and REQUIRED ~= "MIN" or REQUIRED == "TEST" then
            TimingPoints=false
            Metadata = false
            if HitObjects then 
                local cL=tokeniser(line, ",")
                for i=1, 5, 1 do
                    cL[i] = tonumber(cL[i])
                end
                cL[6] = nil
                local new_note = notesClass:new(iterator, cL[1], cL[3], speed)
                table.insert(note_table, new_note)
                iterator = iterator+1
            end
            HitObjects = true
        else if (line == "[Metadata]" or Metadata) and REQUIRED ~= "SONG" then
            General = false
            if Metadata then
                local cL=tokeniser(line, ":")
                if cL[1] == "Title" then
                    t = cL[2]
                elseif cL[1] == "Version" then
                    v = cL[2]
                end
                if t ~= nil and v ~= nil then
                    local song_data = {title=t, version=v}
                    return song_data
                end 
            end
            Metadata = true
        else if (line == "[General]" or General) and REQUIRED ~= "MIN" then
            if General then
                local cL = tokeniser(line, ":")
                if cL[1] == "AudioFilename" then
                    c = string.sub(cL[2], 2)
                    source = love.audio.newSource(ID..c, "stream")
                    source:play()
                end
            end
        end
    end
end
end
end