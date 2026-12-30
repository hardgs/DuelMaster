-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75991898, "Lavalval Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "return it to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
