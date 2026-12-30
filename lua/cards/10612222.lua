-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10612222, "Yosenjus' Sword Sting", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "return them to the hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }) end, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
