-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9287078, "Dark Renewal", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "you can Special Summon 1 DARK Spellcaster monster from your Deck or GY.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", race = "Spellcaster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Spellcaster", attribute = "DARK" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
