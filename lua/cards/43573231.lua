-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43573231, "Morpho Butterspy", function(c)
  c:ignition{ range = { "monster" }, description = "it loses 1000 ATK and DEF.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -1000, def = 0, dur = "end_turn" }) end }
end)
