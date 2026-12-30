-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28066831, "Gusto Thunbolt", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 WIND Psychic-Type monster with 1500 or less DEF from your Deck.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) and kit.check_cond(g, { t = "and", c = { { t = "phase", phase = "battle", who = "me" }, { t = "phaseEnd" } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Psychic", attribute = "WIND" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
