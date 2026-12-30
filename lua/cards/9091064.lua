-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9091064, "Vanquish Soul Jiaolong", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "Add 1 \"Vanquish Soul\" card from your Deck to your hand, except \"Vanquish Soul Jiaolong\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vanquish soul" }, exclude = "vanquish soul jiaolong" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
