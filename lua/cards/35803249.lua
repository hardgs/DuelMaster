-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35803249, "Jinzo - Lord", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 300 damage to your opponent for each card destroyed by this effect.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
