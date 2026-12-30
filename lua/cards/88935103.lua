-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88935103, "Nobledragon Magician", function(c)
  c:ignition{ range = { "spell" }, description = "destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
