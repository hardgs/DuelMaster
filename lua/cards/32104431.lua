-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32104431, "Destruction Sword Memories", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Buster Blader\" monster from the Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", names = { "buster blader" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
