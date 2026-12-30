-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39432962, "Dododo Witch", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Dododo\" monster from your hand in Attack Position or face-down Defense Position, except \"Dododo Witch\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "dododo" }, exclude = "dododo witch" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
