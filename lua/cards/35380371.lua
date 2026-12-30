-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35380371, "Frozen Domain of the Ice Barrier", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Your opponent cannot activate cards or effects in response to the activation of your \"Ice Barrier\" monster effects.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
