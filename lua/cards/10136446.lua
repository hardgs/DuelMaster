-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10136446, "Darklord Eveningstar", function(c)
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects." }
  c:quick{ range = { "monster" }, speed = 2, description = "You can pay 1000 LP", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", names = { "darklord" } } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) end }
end)
