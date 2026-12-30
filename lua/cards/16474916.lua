-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16474916, "Exosister Elis", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand, then if you control \"Exosister Stella\", you gain 800 LP.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "exosister" } }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
