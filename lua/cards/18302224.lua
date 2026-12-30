-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18302224, "Reverse of Neos", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Elemental Hero Neos\" from your Deck in Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "attack", names = { "elemental hero neos" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
