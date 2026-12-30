-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89594399, "Reptilianne Coatl", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand, then, if your opponent controls any monsters with 0 ATK", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Reptile", attribute = "DARK" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
