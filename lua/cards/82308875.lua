-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82308875, "Number 7: Lucky Straight", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 Xyz Material from this card;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "both", where = "hand", filter = { where = "hand", who = "both", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "draw", n = 3, who = "me" }) kit.op(g, { op = "discard", n = 2, who = "me" }) end }
end)
