-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8868767, "Dice It", function(c)
  c:quick{ range = { "monster" }, description = "send 6 cards from the top of your Deck to the GY.", operation = function(g) kit.op(g, { op = "mill", n = 6, who = "me" }) end }
  c:quick{ range = { "monster" }, description = "banish 1 card from your GY.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
