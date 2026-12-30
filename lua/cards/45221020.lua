-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45221020, "Treasure Panda", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Normal Monster from your Deck, whose Level equals the number of cards banished to activate this effect.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
