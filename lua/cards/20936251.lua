-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20936251, "Numeron Storm", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, inflict 1000 damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "numerounius" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
