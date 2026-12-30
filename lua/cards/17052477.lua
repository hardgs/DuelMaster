-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17052477, "Guarded Treasure", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "draw 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "draw 2 cards instead of 1 for your normal draw during your Draw Phase.", condition = function(g) return kit.check_cond(g, { t = "selfOnField" }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
