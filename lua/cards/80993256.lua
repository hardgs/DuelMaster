-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80993256, "Ashura King", function(c)
  c:ignition{ range = { "monster" }, description = "It gains 200 ATK.", condition = function(g) return kit.check_cond(g, { t = "unknown" }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 200, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
