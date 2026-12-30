-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18605135, "Tornado Wall", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Destroy this card when \"Umi\" leaves the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
