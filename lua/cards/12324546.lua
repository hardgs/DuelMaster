-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12324546, "Legendary Ebon Steed", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 200 ATK and DEF.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 200, def = 0, dur = "permanent" }) end }
  c:trigger{ range = { "spell" }, description = "destroy this card instead.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
