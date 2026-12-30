-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50947142, "Scrap-Iron Signal", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the activation, also, after that, Set this card face-down instead of sending it to the GY.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
