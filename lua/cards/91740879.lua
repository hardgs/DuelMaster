-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91740879, "Cauldron of the Old Man", function(c)
  c:ignition{ range = { "monster" }, description = "Gain 500 LP for each counter on this card.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
