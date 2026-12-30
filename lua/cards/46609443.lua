-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46609443, "Chaos-End Master", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 5 or higher monster with 1600 or less ATK from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", levelMin = 5, atkMax = 1600 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
