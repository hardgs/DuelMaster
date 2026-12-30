-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(71275181, "Fifty Fifty?", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add it to your hand or Special Summon it, or if it wasn't, banish it, also shuffle the rest into the Deck.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
