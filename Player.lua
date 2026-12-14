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
