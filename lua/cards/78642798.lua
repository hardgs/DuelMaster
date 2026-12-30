-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78642798, "Golden-Eyes Idol", function(c)
  c:quick{ range = { "monster" }, description = "look at your opponent's hand, also this card's name becomes \"Thousand-Eyes Idol\" until the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
