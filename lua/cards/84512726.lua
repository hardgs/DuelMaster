-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84512726, "Zenet Revelator Nefertari", function(c)
  c:ignition{ range = { "monster" }, description = "You can send it to the GY;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
