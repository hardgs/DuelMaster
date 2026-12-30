-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95642274, "The Humble Sentry", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Reveal your hand, choose 1 card, and shuffle it into the Deck.", operation = function(g) kit.op(g, { op = "revealHand", who = "me" }) end }
end)
