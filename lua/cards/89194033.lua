-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89194033, "Mystical Beast of Serket", function(c)
  c:ignition{ range = { "monster" }, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", names = { "temple of the kings" } }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ range = { "grave" }, description = "It gains 500 ATK.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
