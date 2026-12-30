-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48783998, "Nova Summoner", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 LIGHT Fairy monster with 1500 or less ATK from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Fairy", attribute = "LIGHT", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
