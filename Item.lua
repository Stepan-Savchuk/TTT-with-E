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
-- after this I'll declare every item-abilka(objects)
--  and will implement effect function... after I'll 
