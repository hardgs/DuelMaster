-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48659020, "Spirit Caller", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 or lower Normal Monster from your Graveyard to your side of the field.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", levelMax = 3, isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
