-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6039967, "Vampire Fraulein", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon them from the GYs to your field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
