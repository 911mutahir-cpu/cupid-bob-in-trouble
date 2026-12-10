
-- love.graphics.draw(bob.image, bob.quads[frame], 100, 100, 0, 4, 4)



function love.load()
  objects = {};
  objects.suriken = love.graphics.newImage("sprites/suriken.png")
  objects.suriken:setFilter("nearest", "nearest")
  objects.bob = love.graphics.newImage("sprites/suriken.png")
  objects.bob = { image = love.graphics.newImage("sprites/Bob.png"), quads = {}, fps = 1, time = 0 }
  objects.bob.image:setFilter("nearest", "nearest")
  for i = 0, 2 do
    objects.bob.quads[i + 1] = love.graphics.newQuad(i * 31, 0, 31, 31, objects.bob.image)
  end
  objects.bob.frame = 3
  -- objects.bob.x =

  -- Runs once when the game starts.
  objects.bob.x, objects.bob.y = 400, 300
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 300
  local delta = 0;
  if love.keyboard.isDown("left") then
    delta = -1;
    objects.bob.x = objects.bob.x - speed * dt
  end
  if love.keyboard.isDown("right") then
    delta = delta+1;
    objects.bob.x = objects.bob.x + speed * dt
  end
  if delta == 1 then
    objects.bob.frame = 1
  end
  if delta == -1 then
    objects.bob.frame = 2
  end
  if delta == 0 then
    objects.bob.frame = 3
  end
  if love.keyboard.isDown("up") then objects.bob.y = objects.bob.y - speed * dt end
  if love.keyboard.isDown("down") then objects.bob.y = objects.bob.y + speed * dt end
end

function love.draw()
  -- love.graphics.draw(objects.suriken, x , y , 0, 4, 4)

  love.graphics.draw(objects.bob.image, objects.bob.quads[objects.bob.frame] ,objects.bob.x , objects.bob.y , 0, 4, 4)

end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
