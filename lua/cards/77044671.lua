-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77044671, "Pyramid Turtle", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Zombie monster with 2000 or less DEF from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Zombie" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
