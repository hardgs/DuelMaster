-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(98954375, "Infernity Destroyer", function(c)
  c:trigger{ range = { "grave" }, description = "Inflict 1600 damage to your opponent.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "damage", n = 1600, who = "opponent" }) end }
end)
