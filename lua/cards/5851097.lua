-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5851097, "Vanity's Emptiness", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
