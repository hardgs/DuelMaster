-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80949182, "Battlewasp - Hama the Conquering Bow", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 300 damage to your opponent for each \"Battlewasp\" monster in your GY.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
