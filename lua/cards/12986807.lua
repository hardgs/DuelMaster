-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12986807, "Laval the Greater", function(c)
  c:trigger{ range = { "monster" }, description = "Send 1 card from your hand to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
