-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24521754, "Goldilocks the Battle Landscaper", function(c)
  c:trigger{ range = { "monster" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned", "special_summoned" } }) end, mandatory = true, event = { "normal_summoned", "special_summoned" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:continuous{ stat = { atk = 3000, def = 0 }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 3000 ATK while in the center Main Monster Zone." }
end)
