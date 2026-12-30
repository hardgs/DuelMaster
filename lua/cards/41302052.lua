-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41302052, "Trickstar Bella Madonna", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 200 damage to your opponent for each \"Trickstar\" monster in your GY with a different name.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 200, who = "opponent" }) end }
end)
