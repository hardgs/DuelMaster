-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88132637, "Twin-Headed Wolf", function(c)
  c:ignition{ range = { "monster" }, description = "negate the effects of Flip monsters destroyed by battle with this card.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", race = "Fiend" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
