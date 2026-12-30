-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9634146, "Signal Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 800 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 card on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
end)
