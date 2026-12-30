-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79072916, "Myutant Blast", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can banish that opponent's monster.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
