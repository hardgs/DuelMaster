-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94798725, "Gunkan Suship Uni-class Super-Dreadnought", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
