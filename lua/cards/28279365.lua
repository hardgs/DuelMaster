-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28279365, "Blink Out", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return it to the Extra Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster", isLink = true } }) end, operation = function(g) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 of the monsters from your GY that was sent there as its Link Material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
