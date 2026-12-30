-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35781051, "Arcana Force III - The Empress", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Arcana Force\" monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "arcana force" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
