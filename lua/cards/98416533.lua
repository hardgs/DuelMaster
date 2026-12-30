-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98416533, "Melffy Wally", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can return this card to the hand", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon 2 \"Melffy\" monsters from your Deck with different names from each other, except \"Melffy Wally\".", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "melffy" }, exclude = "melffy wally" }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
