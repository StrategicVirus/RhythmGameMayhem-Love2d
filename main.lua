require "menu" -- Needed to load other screens, and later functions from other scripts

local screen = nil -- This is what will allow me to load new screens from anywhere, while keeping access to functions used in previous scripts

function changeGameScreen(s) -- allows me to change the screen *specific function*
	screen = s
	screen.load() -- Initialises the new screen by loading it through this function
end

function love.load() -- what is loaded at the beginning of the script.
	changeGameScreen(menu) -- loads the new screen immediately
	love.window.setFullscreen(true) -- sets the game to be full screen. 
end

function love.update(dt) screen.update(dt) end -- allows me to update functions and variables
function love.draw() screen.draw() end -- allows me to draw new items to the screen

function love.keypressed(key) -- allows me to use keys in order to interact with my program
	if (key == "escape") then
		love.event.quit() -- quits the game if i press the escape key
	else 
		screen.keypressed(key) -- if i press any other button, it passes it along to the current screen
	end
end

function love.mousepressed(x, y, button) -- same as keypressed, just with mouse. has few uses in comparison, only for menus.
	screen.mousepressed(x, y, button)
end
