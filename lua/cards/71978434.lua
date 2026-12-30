-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71978434, "Deep Sea Minstrel", function(c)
  c:ignition{ range = { "monster" }, description = "look at your opponent's hand and banish 1 card from their hand face-up, until the End Phase.", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can send the top 3 cards of your Deck to the GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
end)
