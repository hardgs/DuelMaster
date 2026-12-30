-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76848240, "Non Aggression Area", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 card from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) end }
end)
