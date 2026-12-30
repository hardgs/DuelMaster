-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84824728, "Treasure Panther", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "change them to Attack Position, then if you changed 3 monsters to Attack Position by this effect", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = false, pos = "defense" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "damage", n = 900, who = "opponent" }) end }
end)
