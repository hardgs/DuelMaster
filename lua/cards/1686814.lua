-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1686814, "Ultimaya Tzolkin", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Power Tool\" Synchro Monster or 1 Level 7 or 8 Dragon-Type Synchro Monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Dragon", names = { "power tool" }, level = 7, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
