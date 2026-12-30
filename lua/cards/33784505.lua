-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33784505, "Jar Robber", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Negate the effect of the \"Pot of Greed\" and draw 1 card from your Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
