-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11493868, "Fortissimo", function(c)
  c:ignition{ range = { "monster" }, description = "it gains 800 ATK until your next Standby Phase (even if this card leaves the field).", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "melodious" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 800, def = 0, dur = "permanent" }) end }
end)
