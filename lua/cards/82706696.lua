-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82706696, "GMX - VELOX", function(c)
  c:ignition{ range = { "monster" }, description = "gain 200 LP.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 200, who = "me" }) end }
end)
