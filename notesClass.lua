notesClass={id=0, x=0, hitTime=0, speed=0, column=0}
notesClassMT = {__index = notesClass}

local function getColumn(c)
    if c == 64 then
        return 1
    elseif c == 192 then
        return 2
    elseif c == 320 then
        return 3
    elseif c == 448 then
        return 4
    else
       -- print("this is not a 4K map. Error")
    end
end

function notesClass:new(id, x, hitTime, speed)
    local note=setmetatable({id=0, x=0, hitTime=0, speed=0, column=0},  notesClassMT)
    x=tonumber(x)
    note.id=id or 0
    note.x=x or 0
    note.hitTime=tonumber(hitTime) or 0
    note.speed=tonumber(speed) or 0
    note.image = love.graphics.newImage("img/Note_1.png")
    note.off_screen = true
    note.updated = false
    return note
end

function notesClass:load() 
end

function notesClass:update(dt)
    if notesClass.id <= current_max then
        notesClass.hitTime = notesClass.hitTime +( 1 * 5 )

        if notesClass.hitTime > 1080 then
            notesClass.off_screen = true
        end

        if notesClass.updated == false then
            update_time = love.timer.getTime() - chart_time_start 
            notesClass.hitTime = notesClass.hitTime + update_time
            notesClass.updated = true
            notesClass.off_screen = false 
        end
    end
    print(notesClass.hitTime)
end
function notesClass:draw()
    if notesClass.off_screen == false then
        love.graphics.draw(notesClass.image, notesClass.x, notesClass.hitTime, 0, scale, scale)
    end
end

return notesClass
