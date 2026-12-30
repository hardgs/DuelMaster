-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28168762, "Sunvine Gardna", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ range = { "grave" }, description = "End the Battle Phase after the Damage Step.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
