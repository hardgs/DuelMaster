-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95923441, "Triamid Hunter", function(c)
  c:ignition{ range = { "monster" }, description = "send it to the Graveyard", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spell", names = { "triamid" } } }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
