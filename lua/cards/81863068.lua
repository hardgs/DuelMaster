-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81863068, "Hiro's Shadow Scout", function(c)
  c:trigger{ range = { "monster" }, description = "Your opponent draws 3 cards.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "draw", n = 3, who = "opponent" }) end }
end)
