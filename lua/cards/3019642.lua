-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3019642, "Cyberdark Keel", function(c)
  c:trigger{ range = { "grave" }, description = "Inflict 300 damage to your opponent.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
  c:trigger{ range = { "grave" }, description = "destroy the monster equipped to it by its effect, instead.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
