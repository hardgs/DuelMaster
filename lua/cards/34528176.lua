-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34528176, "Dragunity Knight - Areus", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Dragunity\" Tuner from your GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "dragunity" }, typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
