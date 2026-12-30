-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91337277, "Big Inflate Dragon", function(c)
  c:trigger{ range = { "monster" }, description = "this card's ATK becomes 10,000 until the end of this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "setStat", sel = { t = "self" }, key = "atk", value = 10000 }) end }
end)
