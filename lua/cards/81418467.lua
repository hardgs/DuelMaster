-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81418467, "Primite Imperial Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "Negate the effects of all face-up monsters your opponent currently controls.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", isNormal = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
