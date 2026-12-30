-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5998840, "XX-Saber Boggart Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 4 or lower \"X-Saber\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "x-saber" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
