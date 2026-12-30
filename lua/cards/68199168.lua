-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68199168, "Harr, Generaider Boss of Storms", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can Tribute 2 \"Generaider\" and/or Spellcaster monsters;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 2, filter = { where = "field", who = "both", kind = "monster", race = "Spellcaster", names = { "generaider" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
