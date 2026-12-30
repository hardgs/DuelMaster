-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1557341, "Rose, Warrior of Revenge", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 300 damage to your opponent.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "damage_dealt", reason = "battle", who = "opponent" }) end, mandatory = true, event = "damage_dealt", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
