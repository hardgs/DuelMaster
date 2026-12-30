-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33423043, "D.D. Designator", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Look at your opponent's hand, and if they have the declared card in their hand, remove that 1 card from play.", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
