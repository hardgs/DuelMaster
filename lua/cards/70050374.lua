-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70050374, "Twin-Barrel Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "destroy it.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "summoned" } }) end, event = "summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
