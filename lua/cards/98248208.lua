-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98248208, "Driangle, Dragon of the Dark Deep", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can send the top card of your Deck to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 500, def = 0, dur = "permanent" }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
