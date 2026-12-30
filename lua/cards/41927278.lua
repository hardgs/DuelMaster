-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41927278, "Double-Edged Sword", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send this card to the GY.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
