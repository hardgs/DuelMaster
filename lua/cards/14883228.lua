-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14883228, "Typhoon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
