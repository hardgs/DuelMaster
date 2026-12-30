-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(24878656, "Toy Box", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy that opponent's monster.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
