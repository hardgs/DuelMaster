-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62784717, "Tour of Doom", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Your opponent cannot Normal Summon or Flip Summon until the End Phase.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) end }
end)
