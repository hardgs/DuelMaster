-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69053263, "Black Rose Garden", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Inflict 100 damage to your opponent for each Plant monster in your GY and banishment, then if this card was destroyed by the effect of \"Black Rose Dragon\"", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "chain" }, { t = "event", event = { "destroyed", "battle_destroyed" } } } }) end, operation = function(g) kit.op(g, { op = "damage", n = 100, who = "opponent" }) kit.op(g, { op = "damage", n = 2400, who = "opponent" }) end }
end)
