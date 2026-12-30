-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82159583, "Clown Crew Biancaviso", function(c)
  c:trigger{ range = { "monster" }, description = "Negate the effects of face-up cards your opponent controls, equal to the number of monsters Tributed.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
