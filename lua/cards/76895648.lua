-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76895648, "Dangerous Machine Type-6", function(c)
  c:ignition{ range = { "monster" }, description = "Discard 1 card.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Your opponent discards 1 card.", operation = function(g) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Your opponent draws 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 monster your opponent controls.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
