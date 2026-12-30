-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(168917, "Vylon Hept", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon that target in face-up Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "vylon" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "defense" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
