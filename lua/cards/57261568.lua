-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57261568, "Flower Cardian Peony with Butterfly", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 1 card, and if you do, show it, then, if it is a \"Flower Cardian\" monster", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
