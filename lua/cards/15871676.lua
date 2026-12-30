-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15871676, "Constellar Aldebaran", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 \"Constellar\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "constellar" }, level = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
