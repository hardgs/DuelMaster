-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1154611, "Paleozoic Leanchoilia", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon this card as a Normal Monster (Aqua/WATER/Level 2/ATK 1200/DEF 0).", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "banished", who = "both", filter = { where = "banished", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
