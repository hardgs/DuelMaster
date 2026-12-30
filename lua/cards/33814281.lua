-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33814281, "Dark Contract with Patent License", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can inflict 1000 damage to your opponent, also, while this card is on the field", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = "special_summoned", who = "opponent" }) end, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) kit.op(g, { op = "lock", who = "opponent", kind = "summon", dur = "end_turn" }) end }
end)
