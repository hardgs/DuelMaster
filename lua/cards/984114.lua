-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(984114, "Expressroid", function(c)
  c:trigger{ range = { "monster" }, description = "add those targets to your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "summoned" } }) end, event = "summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "roid" }, exclude = "expressroid" } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
