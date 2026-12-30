-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49275969, "Nidhogg, Generaider Boss of Ice", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 \"Generaider\" monster or 1 Wyrm monster;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "generaider" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
