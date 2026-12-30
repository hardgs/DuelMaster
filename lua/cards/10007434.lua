-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10007434, "Zenet Revelator Amenhotep", function(c)
  c:ignition{ range = { "monster" }, description = "You can send it to the GY;", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can banish this card from your GY", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 0, max = 3 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", isNormal = true } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
