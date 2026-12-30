-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97165977, "Lunalight Panther Dancer", function(c)
  c:trigger{ range = { "grave" }, description = "This card gains 200 ATK until the end of the Battle Phase.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 200, def = 0, dur = "permanent" }) end }
end)
