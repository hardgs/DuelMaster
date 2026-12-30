-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94667532, "Mecha-Dog Marron", function(c)
  c:trigger{ range = { "grave" }, description = "inflict 1000 damage to both players.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
  c:trigger{ range = { "grave" }, description = "inflict 1000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
