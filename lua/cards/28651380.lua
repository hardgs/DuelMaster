-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28651380, "Raviel, Lord of Phantasms - Shimmering Scraper", function(c)
  c:quick{ range = { "grave" }, speed = 2, description = "You can Tribute 1 monster;", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
