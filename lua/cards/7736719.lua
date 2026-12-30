-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7736719, "Vortex Trooper", function(c)
  c:trigger{ range = { "monster" }, description = "draw 2 cards.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
  c:trigger{ range = { "grave" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
