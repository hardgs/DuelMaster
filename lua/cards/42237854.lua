-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42237854, "Metalhold the Moving Blockade", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon this card as an Effect Monster (Machine-Type/EARTH/Level 4/ATK 0/DEF 0)", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
