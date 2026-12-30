-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87102774, "Golden Ladybug", function(c)
  c:ignition{ range = { "monster" }, description = "gain 500 LP.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
