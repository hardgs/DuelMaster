-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3030892, "Test Ape", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 4 or lower \"Gladiator Beast\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "gladiator beast" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
