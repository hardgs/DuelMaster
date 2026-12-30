-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7243511, "Koalo-Koala", function(c)
  c:ignition{ range = { "monster" }, description = "destroy it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
