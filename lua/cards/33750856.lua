-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33750856, "Code Hack", function(c)
  c:activate{ range = { "set" }, speed = 3, description = "You can banish this card from your GY;", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
