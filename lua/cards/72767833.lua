-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72767833, "Card Rotator", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send 1 card from your hand to the Graveyard.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
