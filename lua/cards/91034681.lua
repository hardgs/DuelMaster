-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91034681, "Frightfur Daredevil", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 1000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can inflict 500 damage to your opponent for each \"Frightfur\" monster in your Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
