-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82315403, "Cyber Eternity Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Cyber Dragon\" from your hand, Deck, or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "cyber dragon" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
