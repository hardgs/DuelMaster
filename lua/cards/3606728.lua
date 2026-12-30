-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3606728, "Gagaga Girl", function(c)
  c:trigger{ range = { "monster" }, description = "its ATK becomes 0.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 0 }) end }
end)
