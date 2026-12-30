-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41097056, "Synchro Cracker", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the Extra Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", isSynchro = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true, isSynchro = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
