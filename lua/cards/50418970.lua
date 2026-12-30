-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50418970, "Spirit Burner", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 600 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
  c:activate{ range = { "hand" }, description = "you can add it to your hand instead of conducting a normal draw during your Draw Phase.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
