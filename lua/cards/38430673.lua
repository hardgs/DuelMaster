-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38430673, "Grand Convergence", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 300 damage to your opponent and destroy all monsters on the field.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "macro cosmos" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
