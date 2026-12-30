-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36629203, "Ally of Justice Core Destroyer", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy that monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
