-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6061630, "Magical Exemplar", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Spellcaster monster from your hand or GY whose Level is equal to the number of Spell Counters you removed.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Spellcaster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
