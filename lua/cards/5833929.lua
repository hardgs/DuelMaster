-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5833929, "Melffy Godmommy", function(c)
  c:trigger{ range = { "monster" }, description = "You can detach 5 materials from this card;", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, event = "special_summoned", cost = function(g) if kit.pay(g, { op = "detach", n = 5 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = { where = "field", who = "opponent", kind = "any" }, n = { min = 1, max = 99, all = true } } }) end }
end)
