-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16024176, "Flower Cardian Pine with Crane", function(c)
  c:trigger{ range = { "monster" }, description = "Draw 1 card, and if you do, show it", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon it if it is a \"Flower Cardian\" monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:trigger{ range = { "monster" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
