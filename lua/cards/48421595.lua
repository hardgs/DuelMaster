-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48421595, "Necro Synchron", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 1 Plant monster from your Deck.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Plant", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
