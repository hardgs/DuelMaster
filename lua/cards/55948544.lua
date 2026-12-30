-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55948544, "Judgment of the Pharaoh", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "your opponent cannot Normal Summon, Set, Flip Summon, or Special Summon a monster(s) or activate an Effect Monster's effect.", operation = function(g) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) kit.op(g, { op = "negate", destroy = false }) end }
end)
