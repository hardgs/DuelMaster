-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83546647, "Wolf in Sheep's Clothing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon it from your hand, and 1 monster with the same name from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
