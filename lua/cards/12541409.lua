-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12541409, "Infernity Suppression", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Negate the effect, then", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "hand", who = "me", op = "=", n = 0 }, { t = "chain", who = "opponent", kind = "monster" } } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
