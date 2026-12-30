-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93483212, "Odin, Father of the Aesir", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "end", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
