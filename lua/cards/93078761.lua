-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93078761, "Diced Dice", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 card from your Deck to your hand that requires a die roll.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "Return this card to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
