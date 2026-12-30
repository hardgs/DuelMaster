-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90980792, "Dark Jeroid", function(c)
  c:trigger{ range = { "monster" }, description = "it loses 800 ATK.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "summoned" } }) end, event = "summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -800, def = 0, dur = "end_turn" }) end }
end)
