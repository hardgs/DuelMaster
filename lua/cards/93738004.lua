-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93738004, "Sagitta, Maverick Fur Hire", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 500 damage to your opponent for each monster \"Fur Hire\" you control with a different name, except \"Sagitta, Maverick Fur Hire\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
