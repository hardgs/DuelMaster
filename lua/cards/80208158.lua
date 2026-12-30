-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80208158, "D.D. Esper Star Sparrow", function(c)
  c:continuous{ props = { "cannot_be_attack_target" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" } } }) end, description = "Your opponent cannot target other monsters you control with effects or for attacks." }
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your Graveyard in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
end)
