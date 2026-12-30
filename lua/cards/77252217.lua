-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77252217, "Chainsaw Insect", function(c)
  c:trigger{ range = { "monster" }, description = "Your opponent draws 1 card.", condition = function(g) return kit.self_ok(g, "attacker") and kit.check_cond(g, { t = "event", event = "battle_end" }) end, mandatory = true, event = "battle_end", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "opponent" }) end }
end)
