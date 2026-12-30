-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42421606, "Number 85: Crazy Box", function(c)
  c:ignition{ range = { "monster" }, description = "This card cannot attack.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "Draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "Your opponent discards 1 card.", operation = function(g) kit.op(g, { op = "discardRandom", n = 1, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "Negate the effects of 1 face-up card on the field until the end of this turn.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:ignition{ range = { "monster" }, description = "Destroy 1 card on the field.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "field", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } } }) end }
  c:ignition{ range = { "monster" }, description = "Destroy this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
