-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3027001, "Fake Trap", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
