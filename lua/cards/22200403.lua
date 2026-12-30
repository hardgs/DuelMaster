-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22200403, "Hypnosister", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 800 ATK and DEF.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 800, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "monster" }, description = "Destroy that monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "grave" }, description = "Draw 1 card.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
