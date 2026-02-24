require "song_select" --Allows me to load other screens, and use functions from other scripts

menu = {} -- Allows for you to call the "love." functions from each individual script, while not needing to call them again 

function menu.load() -- loads the menu screen
	button = love.graphics.newImage("img/Note_1.png") -- loads the Note_1 image as "button" so i can access it later through the script. 
	local r, g, b = love.math.colorFromBytes(0x84, 0xC1, 0xEE) -- initialises the r, g, and b functions locally for me to use later within this function. 
	love.graphics.setBackgroundColor(r, g, b) -- sets the background colour to the values i set previously. 
end

function menu.update() -- would update anything that would need to be updated every frame. 
	--Nothing needs to be updated here but will not work without the function
end

function menu.draw() -- Draws anything that would be required onto the screen, does this every frame
	love.graphics.draw(button, 100, 400, 0, 0.07, 0.07) -- Loads the button image from earlier into a specified location in my game
	love.graphics.print("Rhythm Game Mayhem", 100, 100, 0, 3, 3) -- loads the text "Rhythm Game Mayhem" into a specified location on the screen
end
function menu.keypressed(key)
	
end

function menu.mousepressed(x, y, button) -- is one of very few places where the mousepressed function will be used.
	if button == 1 then -- will only work if is left clicked
		if ((x > 100 and x < 230) and (y > 400 and y < 490)) then -- checks the location of the cursor
			changeGameScreen(song_select) -- changes the screen to select so i can go onto the song select as my next menu.
		end
	end
end
