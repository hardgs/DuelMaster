-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26556950, "Number 84: Pain Gainer", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 600 damage to your opponent immediately after it resolves.", condition = function(g) return kit.check_cond(g, { t = "unknown" }) end, operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } }) end }
end)
