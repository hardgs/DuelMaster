-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98153934, "Phantom Knights' Spear", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict 500 damage to your opponent immediately after it resolves.", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
