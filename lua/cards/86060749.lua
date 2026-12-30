-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86060749, "Stall Turn", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Banish 3 cards from the top of your Deck, face-down;", operation = function(g) kit.op(g, { op = "millBanish", n = 3, faceDown = true }) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
