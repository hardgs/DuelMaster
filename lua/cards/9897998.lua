-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9897998, "Gusto Codor", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 WIND Psychic-Type monster with 1500 or less DEF from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Psychic", attribute = "WIND" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
