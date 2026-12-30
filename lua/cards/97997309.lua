-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97997309, "Spellbook of Fate", function(c)
  c:ignition{ range = { "monster" }, description = "Change 1 monster on the field to face-down Defense Position or face-up Attack Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { where = "field", who = "both", kind = "monster", faceUp = false, pos = "defense" }, n = { min = 1, max = 1 } }, pos = "facedown" }) end }
  c:ignition{ range = { "monster" }, description = "Banish 1 card your opponent controls.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
