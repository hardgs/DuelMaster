-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67797569, "Lavalval Salamander", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 2 cards, then, if you have a FIRE monster in your hand", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
end)
