-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49407319, "Star Mine", function(c)
  c:trigger{ range = { "grave" }, description = "Take 2000 damage", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "me" }) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
  c:trigger{ range = { "grave" }, description = "Destroy this card", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, mandatory = true, event = { "destroyed", "battle_destroyed" }, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "damage", n = 2000, who = "me" }) end }
end)
