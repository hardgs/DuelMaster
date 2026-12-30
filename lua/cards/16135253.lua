-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16135253, "Agido", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Fairy-Type monster from your Graveyard whose Level is equal to the number rolled.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", race = "Fairy" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
