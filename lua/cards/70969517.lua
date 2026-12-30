-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70969517, "Phantom Beast Rock-Lizard", function(c)
  c:trigger{ range = { "grave" }, description = "inflict 500 damage to your opponent.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:trigger{ range = { "grave" }, description = "inflict 2000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" }, reason = "effect" }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
end)
