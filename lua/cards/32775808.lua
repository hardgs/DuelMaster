-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32775808, "Archfiend's Manifestation", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Summoned Skull\" from your hand, Deck, or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "summoned skull" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
