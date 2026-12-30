-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18252559, "Secret Blast", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 300 damage to your opponent for each card they control.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
  c:trigger{ range = { "spell" }, description = "Inflict 1000 damage to your opponent.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
