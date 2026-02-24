require("load_level")

game={}
scale=0.0520833333
allNotes={
    {x=0, hitTime=0, speed=0.07, column=0}, {id=0}
}
current_max = 30
chart_time_start = love.timer.getTime()

function game.load()
    local r, g, b = love.math.colorFromBytes(0x00, 0x00, 0x00)
    love.graphics.setBackgroundColor(r, g, b)
    if love.filesystem.getInfo("RGM") == nil then
        love.filesystem.createDirectory("RGM")
    end
    note_image = love.graphics.newImage("img/Note_1.png")
    --next line is used for testing purposes on chart loading, commented out for screen tests. 
    --load_chart("173612 xi - FREEDOM DiVE","xi - FREEDOM DiVE (razlteh) [4K Another]", 7)
    load_chart("Testing_script", "Multiple_notes_test", 0)

    
end

function game.update(dt)
    notesClass:update()
end

function game.draw()
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle("line", 700, 0, 500, 1280) -- 700 to 1200
    love.graphics.rectangle("line", 720, 20, 100, 1240) -- 720 to 820
    love.graphics.rectangle("line", 840, 20, 100, 1240) -- 840 to 940
    love.graphics.rectangle("line", 960, 20, 100, 1240) -- 960 to 1060
    love.graphics.rectangle("line", 1080, 20, 100, 1240) -- 1080 to 1180
    notesClass:draw()
end

function game.keypressed(key)
    if (key == "d") then
        print("delete column 1")
        current_max = current_max+ 1
    elseif (key == "f") then
        print("delete column 2")
        current_max = current_max+ 1
    elseif (key == "j") then
        print("delete column 3")
        current_max = current_max+ 1
    elseif (key == "k") then
        print("delete column 4") 
        current_max = current_max+ 1
    end
end