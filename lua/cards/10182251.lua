-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10182251, "Lyrilusc - Beryl Canary", function(c)
  c:ignition{ range = { "hand" }, description = "This card gains 200 ATK, also its control cannot switch.", condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "hand" }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "lyrilusc" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 200, def = 0, dur = "permanent" }) end }
end)
