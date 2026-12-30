-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58185394, "Giant Kozaky", function(c)
  c:ignition{ range = { "monster" }, description = "destroy this card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any", faceUp = true, names = { "kozaky" } }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
