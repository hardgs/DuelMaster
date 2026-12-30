-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32362575, "Magical Merchant", function(c)
  c:trigger{ range = { "monster" }, description = "add that card to your hand, also send the remaining cards to the GY.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
