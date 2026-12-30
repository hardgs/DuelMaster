-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88283496, "Garmr of the Nordic Beasts", function(c)
  c:ignition{ range = { "monster" }, description = "You can return that monster to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
