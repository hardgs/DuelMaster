-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93020401, "Mekk-Knight Orange Sunset", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Mekk-Knight\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "mekk-knight" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
