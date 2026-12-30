-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75652080, "Double Cyclone", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy them.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
