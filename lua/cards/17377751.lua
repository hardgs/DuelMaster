-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17377751, "Blackwing - Gram the Shining Star", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower non-Tuner \"Blackwing\" monster from your hand, but its effects are negated.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "blackwing" }, levelMax = 4, nonTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
