-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26381750, "Soaring Eagle Above the Searing Land", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:trigger{ range = { "monster" }, description = "banish it when it leaves the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
