-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67779172, "Black-Winged Strafe", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send that monster to the Graveyard.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
