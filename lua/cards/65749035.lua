-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65749035, "Gungnir, Dragon of the Ice Barrier", function(c)
  c:ignition{ range = { "monster" }, description = "destroy them.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
