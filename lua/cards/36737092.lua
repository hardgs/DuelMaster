-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36737092, "Synchro Change", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Synchro Monster from your Extra Deck whose Level is the same as the removed monster's.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
