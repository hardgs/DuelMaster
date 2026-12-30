-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11813722, "Barkion's Bark", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Your opponent cannot activate Trap Cards this turn.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "trap", dur = "end_turn" }) end }
end)
