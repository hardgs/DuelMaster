-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36346532, "Paleozoic Cambroraster", function(c)
  c:ignition{ range = { "monster" }, description = "send it to the GY, and if you do, Set 1 \"Paleozoic\" Trap directly from your Deck.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { where = "spelltrap", who = "both", kind = "spelltrap" } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
