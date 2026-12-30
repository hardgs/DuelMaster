-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18511599, "Evolzar Solda", function(c)
  c:continuous{ props = { "indestructible_effect" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card cannot be destroyed by card effects while it has Xyz Material." }
  c:trigger{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, event = "special_summoned", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
