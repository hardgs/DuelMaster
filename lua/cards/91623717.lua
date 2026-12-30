-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91623717, "Chain Strike", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict 400 damage to your opponent times the Chain Link number of this card.", operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)
