-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29735721, "Spell Vanishing", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 2 cards from your hand.", operation = function(g) kit.op(g, { op = "discard", n = 2, who = "me" }) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "revealHand", who = "opponent" }) end }
end)
