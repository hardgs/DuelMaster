-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71415349, "Humpty Grumpty", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
  c:trigger{ range = { "monster" }, description = "It gains 800 ATK until the end of this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "flipped", "flip_summoned" } }) end, mandatory = true, event = { "flipped", "flip_summoned" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "end_turn" }) end }
end)
