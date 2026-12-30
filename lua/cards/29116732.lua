-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29116732, "Daybreaker", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Daybreaker\" from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "daybreaker" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
