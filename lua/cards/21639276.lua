-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21639276, "Kashtira Preparations", function(c)
  c:quick{ range = { "monster" }, description = "You can look at your opponent's hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
