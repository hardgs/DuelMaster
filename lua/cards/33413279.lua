-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33413279, "Explosive Magician", function(c)
  c:ignition{ range = { "monster" }, description = "destroy that target.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { where = "spelltrap", who = "opponent", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
