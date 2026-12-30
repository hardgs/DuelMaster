-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43694481, "Blizzard Falcon", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 1500 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 1500, who = "opponent" }) end }
end)
