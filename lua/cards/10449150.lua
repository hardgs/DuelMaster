-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10449150, "Shuttleroid", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can banish this card.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "any" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
