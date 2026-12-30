-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17269895, "King's Resonance", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 DARK Synchro Monster from your GY or banishment.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "DARK", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
