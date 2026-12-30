-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68215963, "Crystal Beast Emerald Tortoise", function(c)
  c:ignition{ range = { "monster" }, description = "change that target to Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "defense" }) end }
end)
