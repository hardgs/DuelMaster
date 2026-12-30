-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70284332, "Tuner's Scheme", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card when that monster is removed from the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
