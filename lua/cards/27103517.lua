-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27103517, "Wicked Acolyte Chilam Sabak", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card in Defense Position, and if you do, it is treated as a Tuner.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)
