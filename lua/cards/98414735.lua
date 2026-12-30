-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98414735, "Paleozoic Canadia", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "change it to face-down Defense Position.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
  c:activate{ description = "You can Special Summon this card as a Normal Monster (Aqua/WATER/Level 2/ATK 1200/DEF 0).", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
