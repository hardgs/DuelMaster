-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18816758, "Infestation Wave", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy that target.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
