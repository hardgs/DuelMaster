-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56818742, "Transcendosaurus Exaraptor", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Dinosaur monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Dinosaur" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
