-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10755153, "Guardian Ceal", function(c)
  c:ignition{ range = { "monster" }, description = "destroy that target.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
