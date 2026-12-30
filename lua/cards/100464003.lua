-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(100464003, "Craydeath the Four Dimensional Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Level 4 or lower monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Draw 5 cards instead of 1 for your normal draw during your next Draw Phase.", operation = function(g) kit.op(g, { op = "draw", n = 5, who = "me" }) end }
end)
