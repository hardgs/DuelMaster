-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50065971, "Superheavy Samurai Stealth Ninja", function(c)
  c:continuous{ props = { "attack_in_defense" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card can attack while in face-up Defense Position." }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
