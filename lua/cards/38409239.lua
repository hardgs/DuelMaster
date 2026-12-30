-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38409239, "Ghoti Cosmos", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 Fish Synchro Monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Fish", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
