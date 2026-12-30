-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97567736, "Edge Imp Tomahawk", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 800 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)
