-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56570271, "Destiny HERO - Disk Commander", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 2 cards.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
