-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20720928, "Metaphys Factor", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent cannot activate cards or effects in response to your \"Metaphys\" monsters' effect activations.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
