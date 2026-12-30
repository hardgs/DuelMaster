-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23440231, "Infernoid Devyaty", function(c)
  c:trigger{ range = { "monster" }, description = "You can Tribute 1 monster;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
