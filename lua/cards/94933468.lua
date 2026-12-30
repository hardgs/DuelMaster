-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94933468, "Vain Betrayer", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "It cannot attack, also its effects are negated.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_attack", dur = "end_turn" }) end }
  c:trigger{ range = { "spell" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "left_field" }) end, mandatory = true, event = "left_field", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
