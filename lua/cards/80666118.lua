-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80666118, "Scarlight Red Dragon Archfiend", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 500 damage to your opponent for each monster destroyed.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
