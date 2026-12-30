-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40894584, "Jigabyte", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Spellcaster" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 monster with 1500 ATK and 200 DEF from your Deck, except \"Jigabyte\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "jigabyte" }, exclude = "jigabyte", atk = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
