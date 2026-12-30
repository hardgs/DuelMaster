-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45178472, "Full House", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy them.", target = function(g) return kit.target(g, { t = "target", n = { min = 2, max = 2 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
