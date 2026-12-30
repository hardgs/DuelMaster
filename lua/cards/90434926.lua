-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90434926, "Veil of Darkness", function(c)
  c:ignition{ range = { "monster" }, description = "send them to the GY", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "draw", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "draw", who = "me" }) end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
end)
