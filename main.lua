

-- sprites/suriken.png: 17×17




function love.load()
  objects = {};
  objects.suriken = love.graphics.newImage("sprites/suriken.png")
  objects.suriken:setFilter("nearest", "nearest")
  objects.bob = love.graphics.newImage("sprites/suriken.png")
  -- Runs once when the game starts.
  x, y = 400, 300
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 300
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
  if love.keyboard.isDown("up") then y = y - speed * dt end
  if love.keyboard.isDown("down") then y = y + speed * dt end
end

function love.draw()
  love.graphics.draw(objects.suriken, x , y , 0, 4, 4)
  -- love.graphics.circle("fill", x, y, 24)

end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
