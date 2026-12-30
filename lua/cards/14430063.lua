-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14430063, "Archfiend Interceptor", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 500 damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, pos = "attack" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
