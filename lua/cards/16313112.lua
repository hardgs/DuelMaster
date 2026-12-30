-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16313112, "Salamangreat Emerald Eagle", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy that opponent's monster", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
