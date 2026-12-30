-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16906241, "Constellar Alrescha", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Constellar\" monster from your hand in face-up Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = true, pos = "defense", names = { "constellar" } }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
