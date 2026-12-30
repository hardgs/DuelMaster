-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37343995, "Exosister Martha", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand, and if you do, Special Summon 1 \"Exosister Elis\" from your Deck.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", isXyz = true }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
