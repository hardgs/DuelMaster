-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45943123, "Torpedo Takedown", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict 400 damage to your opponent for each card in your hand, and if you do, that monster gains ATK equal to the damage inflicted, until the end of this turn.", limit = { count = 1, per = "turn", scope = "name" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", attribute = "WATER", isXyz = true } }) end, operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
