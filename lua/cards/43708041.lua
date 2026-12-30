-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43708041, "Hazy Glory", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "add that target to your hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
