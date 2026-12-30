-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50766506, "Ninjitsu Art of Duplication", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 \"Ninja\" monster;", condition = function(g) return kit.check_cond(g, { t = "event", event = { "left_field" } }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "ninja" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
