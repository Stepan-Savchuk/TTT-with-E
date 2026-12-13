--TODO: Second-rate:
-- 1.adapt grid to be have more than 3x3 tiles (Gemini advice is to make separate value for cell-size)
-- 2.add checking win for enemy into check4win() (may be possible through adding new argument for character)
-- 3.divide code into modules (Gemini advice about which I hesitate: grid.lua), ai.lua, ui.lua etc.
-- 4.replace number-states with constants (like: MENU, GAME, FINISH etc.)
-- 5.
--Third-rate Priority: add multipliers, like xx banana(which fills current tiles or clears them, depends on which action player takes)

Player = {
 -- sprite = "",
  item1ID = -1,
  item2ID = -1,
  item3ID = -1,
  item1Amount = 0,
  item2Amount = 0,
  item3Amount = 0,
  eraserAmount = 0,
}

function Player:new(player)
  player = player
  setmetatable(player, self)
  self.__index = self
  return player
end

--function Player:initSprite()
  --self.sprite = love.graphics.newImage(self.sprite)
--end

--function Player:getSprite()
--  return self.sprite
--end

function Player:setItemsIDs(item1Id, item2Id, item3Id)
  self.item1ID = item1Id
  self.item2ID = item2Id
  self.item3ID = item3Id
end

function Player:getItemsIDs(assNumber)
  if assNumber == 1 then
    return self.item1ID
  end
  if assNumber == 2 then
    return self.item2ID
  end
  if assNumber == 3 then
    return self.item3ID
  end
end

function Player:setItemsAmount(item1Amount, item2Amount, item3Amount)
  self.item1Amount = item1Amount
  self.item2Amount = item2Amount
  self.item3Amount = item3Amount
end

function Player:getItemsAmount(assNumber)
  if assNumber == 1 then
    return self.item1Amount
  end
  if assNumber == 2 then
    return self.item2Amount
  end
  if assNumber == 3 then
    return self.item3Amount
  end
end

function Player:setEraserAmount(number)
  self.eraserAmount = number
end

function Player:getEraserAmount()
  return self.eraserAmount
end


Item = {
  id = -1,
  name = "",
  isPuttable = false,
  sprite = ""
}

function Item:new(item)
  item = item
  setmetatable(item, self)
  self.__index = self
  return item
end

function Item:effect(...)
  print("ERROR 101: Either THIS item is undefined or effect(...) for this item was not implemented!")
end
-- after this I'll declare every item-abilka(objects) and will implement effect function... after I'll finish polishing classes and refactoring


function love.load()
  playerX = Player:new({-1, -1, -1, 0, 0, 0, 1})
  playerO = Player:new({-1, -1, -1, 0, 0, 0, 1})

 -- playerX:initSprite()
 -- playerO:initSprite()

  playerX_sprite = love.graphics.newImage("X2.png")
  playerO_sprite = love.graphics.newImage("O2.png")

  mx = 3
  my = 3

  Grid = {}

  for i = 0, mx-1, 1 do
    Grid[i] = {}
    for j = 0, mx-1, 1 do
      Grid[i][j] = "NIL"
    end
  end

  Turn = "X"

  hasUsedItem = false
  hasUsedEraser = false

  Win = false
  InGame = true

  State = 0 -- 0 - menu, 1 - game, 2 - aftermath
end

function change_turn(currentTurn)
  if currentTurn == "X" then
    return "O"
  end
  if currentTurn == "O" then
    return "X"
  end
end

function event_handler()
  if Win then
    State = 2
  end
end

function love.update()
  event_handler()
end

function action_fill_cell(x, y, turn)
  if Grid[x][y] == "NIL" then
    Grid[x][y] = Turn
    return true
  end
end

function action_clear_cell(x, y, turn)
  if (Turn == "X" and X_Eraser>0) or (Turn =="O" and O_Eraser>0) then --[put setters and getters after creationg --]
    Grid[x][y] = "NIL"
    if Turn == "X" then
      X_Eraser = X_Eraser - 1
      return
    end
    if Turn == "O" then
      O_Eraser = O_Eraser - 1
      return
    end
  end
end

-- action_use_item is purely prototypical for now(08.12.2026 16:10)

--function action_use_item(item, TURN)
--end

function love.draw()
  if State == 0 then
    love.graphics.print("Press Start to start", 64, 64, 0, 2, 2)
    love.graphics.print("Press RMB to erase opponents(or yours) figure on board", 64, 128, 0, 2, 2)
    love.graphics.print("I think you know how to play Tic-Tac-Toe, don't you?", 64, 192, 0, 2, 2)
    love.graphics.print("Press q to quit, but why would you need that", 64, 256, 0, 2,2)
  end

  if State == 1 then
  
    local testString = "Player " ..Turn
    love.graphics.print(testString, (129*3)+64, 32, 0, 4, 4)
    love.graphics.print("X Eraser left" ..playerX:getEraserAmount(), (129*3)+64, 64, 0, 4, 4)
    love.graphics.print("O Eraser left" ..playerX:getEraserAmount(), (129*3)+64, 96, 0, 4, 4)

    for i = 0, 2, 1 do
      love.graphics.line((129+(129*i)), 0, (129+(129*i)), (129*3))
      love.graphics.line(0, (129+(129*i)), (129*3), (129+(129*i)))
    end
    for i = 0, mx-1, 1 do
      for j = 0, my-1, 1 do
        if Grid[i][j] == "X" then
          love.graphics.draw(playerX_sprite, (i*128), (j*128))
        end
        if Grid[i][j] == "O" then
          love.graphics.draw(playerO_sprite, (i*128), (j*128))
        end
      end
    end
  end
  if State == 2 then
    love.graphics.clear()
    love.graphics.print("WIIIN of someone... maybe? I think so?", 64, 129*2, 0, 3, 3)
   end
end

function love.keypressed(key)
  if State == 0 then
    if key == 's' then
      State = 1
    end
  end
  if key == 'q' then
    love.event.quit(0)
  end
end


--put all of the inside code in separate functions like functions
-- of actiion_ module/system (should rethink my approach)
-- I think I need to implement signals system to actually separate my code
-- and shi, like:
-- if button == 1 then
--    sig = true
--    OR
--    signals:call(2//LMB is pressed)
--or shi like that
--Might actually be useful to implement
-- OR
-- I fuck optimization for now and will just use love.mousepressed
-- or love.mouse in love.update for quick prototyping and when
-- actions will be finished I'll refactor it
function love.mousepressed(x, y, button, istouch, presses)
  if State == 1 then
    if (x > 0 and x < mx*129) and (y > 0 and y < my*129) then
      local tx = math.floor(x/128)
      local ty = math.floor(y/128)

      if button == 1 then
        if Grid[tx][ty] == "NIL" then
          action_fill_cell(tx, ty, Turn)
          if check4win(tx, ty, Turn) then
            Win = true
            return
          end
          Turn = change_turn(Turn)
        end
      end
    end
  end
end

function ai()
  for i = 0, mx-1, 1 do
    for j = 0, my-1, 1 do
      if Grid[i][j] == "NIL" then
        Grid[i][j] = "O"
        return
      end
    end
  end
end

function check4win(cx, cy, maxx, maxy)
  t_check_x = true
  t_check_y = true
  t_check_d = true

  for i=0, mx-1, 1 do
    if Grid[i][cy] ~= Turn then
      t_check_x = false
      break
    end
  end
  if t_check_x == true then
    return true
  end

  for i=0, my-1, 1 do
    if Grid[cx][i] ~= Turn then
      t_check_y = false
      break
    end
  end
  if t_check_y == true then
    return true
  end

  if Grid[0][0] == Turn or Grid[mx-1][my-1] == Turn then
    for i=0, mx-1, 1 do
      if Grid[i][i] ~= Turn then
        t_check_d = false
        break
      end
    end
    if t_check_d == true then
      return true
    end
  end

  t_check_d = true

  if Grid[0][my-1] == Turn or Grid[mx-1][0] == Turn then
    local i = 0
    local j = mx-1
    while i <= my-1 do
      if Grid[j][i] ~= Turn then
        t_check_d = false
        break
      end
      i = i+1
      j = j-1
    end
    if t_check_d == true then
      return true
    end
  end
end
