-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40937767, "Grave Ohja", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 300 damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
