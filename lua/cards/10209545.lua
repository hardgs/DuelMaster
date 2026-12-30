-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10209545, "Decayed Commander", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Zombie Tiger\" from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "zombie tiger" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
