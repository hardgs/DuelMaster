-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28711704, "Toon Black Luster Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "banish it, also this card cannot attack the turn this effect is activated.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", names = { "toon world" } }, n = { min = 1, max = 1 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
