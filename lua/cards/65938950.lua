-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65938950, "Don't Slip, the Dogs of War", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, send this card to the GY.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
