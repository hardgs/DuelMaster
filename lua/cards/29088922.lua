-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29088922, "Fortune Lady Water", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 2 cards.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
