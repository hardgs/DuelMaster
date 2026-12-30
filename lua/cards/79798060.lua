-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79798060, "Earthbound Immortal Ccarayhua", function(c)
  c:ignition{ range = { "monster" }, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "spelltrap", who = "both", kind = "spell", faceUp = true }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card for attacks." }
  c:continuous{ props = { "direct_attack" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack your opponent directly." }
  c:trigger{ range = { "grave" }, description = "Destroy all cards on the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed" }, reason = "effect" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
