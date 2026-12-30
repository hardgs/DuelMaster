-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25339070, "Darklord Nasten", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:quick{ range = { "monster" }, speed = 2, description = "You can pay 1000 LP", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "darklord" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
