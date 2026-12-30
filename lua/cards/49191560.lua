-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49191560, "Charioteer of Prophecy", function(c)
  c:ignition{ range = { "monster" }, description = "add that target to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
