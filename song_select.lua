require "game" -- allows me to load the game state after selecting a level
require "load_level" -- will allow me to load parts of the level i need in order to give the information to the player

song_select = {} -- Allows for me to call love.functions through the main script
details = {name = "", diff_name=""}

--initialises the level to load as needed
function song_select.load()
    if love.filesystem.getInfo("RGM") == nil then
        love.filesystem.createDirectory("RGM")
    end
    local r, g, b = love.math.colorFromBytes(0x84, 0xC1, 0xEE) 
    love.graphics.setBackgroundColor(r, g, b)
    AB = love.graphics.newFont("fonts/Aller_Bd.ttf", 60)
end

function song_select.update()
end

function song_select.draw()
    --sets colour to black
    love.graphics.setColor(0,0,0)
    --draws the score board and song details
    love.graphics.rectangle("fill", 0, 0, 750, 250)
    love.graphics.rectangle("fill", 0, 275, 700, 100)
    love.graphics.rectangle("fill", 0, 400, 700, 100)
    love.graphics.rectangle("fill", 0, 525, 700, 100)
    love.graphics.rectangle("fill", 0, 650, 700, 100)
    love.graphics.rectangle("fill", 0, 775, 700, 100)
    love.graphics.rectangle("fill", 0, 900, 700, 100)
    love.graphics.rectangle("fill", 0, 1025, 700, 100)
    -- Draws available songs
    love.graphics.rectangle("fill", 1200, 0, 780, 100)
    love.graphics.rectangle("fill", 1300, 125, 680, 100) 
    --changes colour to white
    love.graphics.setColor(1,1,1)
    --draws the text, all currently placeholder text
    love.graphics.print("[Song_Name]", AB) -- Song Name
    love.graphics.print("[Difficulty_Name]", AB, 0, 65, 0, 0.5, 0.5) -- Difficulty Name
    love.graphics.print("Freedom Dive", AB, 1300, 125, 0, 0.5, 0.5) -- Songs 

end
--changes game screen when keypad 0 is pressed. meant for developer use at the moment, though will remove later
function song_select.keypressed(key)
    if key == "kp0" then
        changeGameScreen(game)
    end
end
--changes game screen into game screen when pressed on the correct button.
function song_select.mousepressed(x, y, button)
    local x, y = love.mouse.getPosition()
    if x > 1300 and x < 1980 then
        if y > 125 and y < 225 then
            changeGameScreen(game)
        end
    end
end