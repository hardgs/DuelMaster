-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10755984, "Daigusto Eguls", function(c)
  c:ignition{ range = { "monster" }, description = "destroy that target.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
