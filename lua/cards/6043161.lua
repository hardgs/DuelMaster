-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6043161, "R.B. Ga10 Driller", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = true, names = { "r.b." } }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
