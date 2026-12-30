-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8279188, "Depth Amulet", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card during your opponent's 3rd End Phase after activation.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
