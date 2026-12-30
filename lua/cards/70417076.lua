-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70417076, "Performage Wind Drainer", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand, but while it is face-up in the Monster Zone, you cannot Special Summon, except \"Performage\" monsters.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster", names = { "performage" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
