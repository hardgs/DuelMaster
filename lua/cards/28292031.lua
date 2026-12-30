-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28292031, "Dinomorphia Reversion", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can banish this card from your GY;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "dinomorphia" }, isFusion = true }, n = { min = 1, max = 1 } }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
