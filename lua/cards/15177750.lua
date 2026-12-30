-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15177750, "Blessed Winds", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "gain 500 LP.", operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:activate{ description = "shuffle it into the Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Plant" } }) end, operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "shuffle" }) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:activate{ description = "Pay 1000 LP;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "aroma" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
