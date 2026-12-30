-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15270885, "Toon Goblin Attack Force", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack the turn it is Summoned.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
  c:trigger{ range = { "grave" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
