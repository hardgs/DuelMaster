-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95040215, "Blackwing - Nothung the Starlight", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 800 damage to your opponent, then 1 face-up monster your opponent controls loses 800 ATK and DEF.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "special_summoned" } }) end, mandatory = true, event = "special_summoned", operation = function(g) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)
