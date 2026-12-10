
-- love.graphics.draw(bob.image, bob.quads[frame], 100, 100, 0, 4, 4)



function love.load()
  objects = {};
  objects.suriken = love.graphics.newImage("sprites/suriken.png")
  objects.suriken:setFilter("nearest", "nearest")
  objects.bob = love.graphics.newImage("sprites/suriken.png")
  objects.bob = { image = love.graphics.newImage("sprites/Bob.png"), quads = {}, fps = 1, time = 0 }
  objects.bob.image:setFilter("nearest", "nearest")
  for i = 0, 6 do
    objects.bob.quads[i + 1] = love.graphics.newQuad(i * 31, 0, 31, 31, objects.bob.image)
  end
  objects.bob.frame = 3
  -- objects.bob.x =
  objects.bob.speed = 300
  objects.bob.speedy = 0
  -- Runs once when the game starts.
  objects.bob.x, objects.bob.y = 400, 300
  objects.bob.dashtime = 0;
  objects.bob.dashspeed = 800;
  objects.bob.jumptime = 0;
  objects.bob.jumpspeed = 600;
  objects.bob.hitbox = {}

  objects.bob.hitbox.l = 85;
  objects.bob.hitbox.w = 69;

  gravity = 25
end

function love.update(dt)
  -- print(objects.bob.speedy)
  -- Runs every frame. dt is the time since the last frame, in seconds.

  if objects.bob.y < 300 then
    objects.bob.speedy =  objects.bob.speedy - gravity
  end
  if objects.bob.y > 300 then
    objects.bob.y = 300
    objects.bob.speedy = 0
  end
  if objects.bob.y == 300 then
    objects.bob.dashlife = 1
  end

  if objects.bob.dashtime >= 1 then
    objects.bob.speed = objects.bob.speed + objects.bob.dashspeed
  -- else
  else
    objects.bob.y = objects.bob.y - objects.bob.speedy*dt
  end;

  objects.bob.delta = 0;
  if love.keyboard.isDown("left") then
    objects.bob.delta = -1;
    objects.bob.x = objects.bob.x -   objects.bob.speed * dt
    objects.bob.hitbox.x = objects.bob.hitbox.x -   objects.bob.speed * dt
  end
  if love.keyboard.isDown("right") then
    objects.bob.delta = objects.bob.delta+1;
    objects.bob.x = objects.bob.x +   objects.bob.speed * dt
    objects.bob.hitbox.x = objects.bob.hitbox.x + objects.bob.speed * dt
  end

  if objects.bob.delta == 1 then
    objects.bob.frame = 1
  end
  if objects.bob.delta == -1 then
    objects.bob.frame = 2
  end
  if objects.bob.delta == 0 then
    objects.bob.frame = 3
  end

  if objects.bob.dashtime >= 1 then
    if objects.bob.delta == 1 then
      objects.bob.frame = 4
    end
    if objects.bob.delta == -1 then
      objects.bob.frame = 5
    end
    if objects.bob.delta == 0 then
      objects.bob.frame = 6
    end
    objects.bob.speed = objects.bob.speed - objects.bob.dashspeed
    objects.bob.dashtime = objects.bob.dashtime-1;
  end;
  objects.bob.hitbox.x = objects.bob.x + 27;
  objects.bob.hitbox.y = objects.bob.y + 12;
  -- if love.keyboard.isDown("up") then objects.bob.y = objects.bob.y - speed * dt end
  -- if love.keyboard.isDown("down") then objects.bob.y = objects.bob.y + speed * dt end
end

function love.keypressed(key)
  -- print(key)
  if key == 'c' and objects.bob.dashtime == 0 and (objects.bob.y == 300 or objects.bob.dashlife == 1) then
    -- print('c')
    objects.bob.dashlife = 0;
    objects.bob.dashtime = 15;
    -- objects.bob.speed = objects.bob.speed + 100
  end

  if key == 'z' and objects.bob.speedy == 0 then
    -- print('z')
    objects.bob.speedy = objects.bob.speedy + 700;
    -- objects.bob.frame = 6
  end;

end

function love.keyreleased(key)

  if key == 'z' then
    -- print('z')
    if objects.bob.speedy > 0 then
      objects.bob.speedy = 0
    end
  end;

end

function love.draw()
  -- love.graphics.draw(objects.suriken, x , y , 0, 4, 4)
  -- print(objects.bob.dashtime)
  -- print(objects.bob.frame)
  love.graphics.rectangle("line",objects.bob.hitbox.x,objects.bob.hitbox.y,objects.bob.hitbox.w,objects.bob.hitbox.l)
  love.graphics.draw(objects.bob.image, objects.bob.quads[objects.bob.frame] ,objects.bob.x , objects.bob.y , 0, 4, 4)

end


