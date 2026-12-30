-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67865534, "Magician of Hope", function(c)
  c:ignition{ range = { "spell" }, description = "You can negate that attack", operation = function(g) kit.op(g, { op = "negateAttack" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", levelMax = 7, typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
