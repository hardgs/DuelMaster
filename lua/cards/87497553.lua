-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87497553, "Crusadia Testament", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent cannot activate cards or effects in response to the activation of your \"Crusadia\" monster effects this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "all", dur = "end_turn" }) end }
end)
