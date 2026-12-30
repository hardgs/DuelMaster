-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24413299, "The Suppression Pluto", function(c)
  c:ignition{ range = { "monster" }, description = "look at your opponent's hand, then if they have the declared card in their hand, apply 1 of these effects.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
