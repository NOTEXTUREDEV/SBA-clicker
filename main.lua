function love.load()
    default_bear = love.graphics.newImage('assets/default-bear.png')
    love.window.setMode(1280,720)
end

function love.update()
    
end

function love.draw()
    love.graphics.draw(default_bear,640,360,0,1,1,215,215)
end