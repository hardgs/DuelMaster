-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48891960, "Dragunity Knight - Ascalon", function(c)
  c:ignition{ range = { "monster" }, description = "banish it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Dragunity\" Synchro Monster with 3000 or less ATK from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "dragunity" }, atkMax = 3000, isSynchro = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
