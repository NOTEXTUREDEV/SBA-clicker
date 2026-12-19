function love.load()
    default_bear = love.graphics.newImage('assets/default-bear.png')
    background = love.graphics.newImage('assets/ye.png')
    font = love.graphics.newFont('assets/MilkyNice.ttf',16)
    love.graphics.setFont(font)
    love.window.setMode(1280,720)

    clicks = 0
end

function CheckCollision(x1,y1,w1,h1, x2,y2,w2,h2)
  return x1 < x2+w2 and
         x2 < x1+w1 and
         y1 < y2+h2 and
         y2 < y1+h1
end

function love.update()
end

function love.mousepressed()
    if CheckCollision(love.mouse.getX(),love.mouse.getY(),1,1,640-315,360-315,630,630) then
        clicks = clicks + 1
    end
end

function love.draw()
    love.graphics.draw(background,0,0,0,0.8,0.8)
    love.graphics.draw(default_bear,640,360,0,1,nil,315,315)
    love.graphics.setColor(1,0,0,0.6)
    love.graphics.rectangle("fill",640-315,360-315,630,630)

    love.graphics.setColor(1,1,1,1)
    love.graphics.print("Clicks: " .. clicks,0,0,0,3,3)
end