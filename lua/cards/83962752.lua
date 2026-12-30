-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83962752, "Synchro Panic", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Tuner and 1 or more non-Tuners from your GY, whose total Levels equal the targeted monster's, and if you do, they cannot be destroyed by battle or card effects this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", typeInc = "Tuner" }, n = { min = 1, max = 99, minOnly = true } }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
