-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41516133, "Super B.E.S. Metal Slave", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "destroy them.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, names = { "b.e.s." } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
