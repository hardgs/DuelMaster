-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37552929, "Maiden of the Millennium Moon", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, and if you do, for the rest of this turn", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
