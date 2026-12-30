-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74191942, "Painful Choice", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add that card to your hand and discard the remaining cards to the Graveyard.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
