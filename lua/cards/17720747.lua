-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17720747, "Witch of the Black Rose", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 1 card and show it, then, if it is not a monster", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, mandatory = true, event = "normal_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
