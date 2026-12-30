-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17955766, "Neo-Spacian Aqua Dolphin", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) end }
  c:ignition{ range = { "monster" }, description = "take 500 damage.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "damage", n = 500, who = "me" }) end }
end)
