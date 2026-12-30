-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32744558, "R-Genex Overseer", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 Level 3 or lower \"Genex\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "genex" }, levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
