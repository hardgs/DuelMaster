-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59718521, "Mind Over Matter", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "Tribute 1 Psychic-Type monster;", condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", race = "Psychic" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "event" }, approx = true }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
