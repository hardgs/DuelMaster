-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2405631, "Guoglim, Spear of the Ghoti", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
