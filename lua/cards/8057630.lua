-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8057630, "Core Reinforcement", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "destroy that monster.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = { "destroyed", "battle_destroyed" } }, { t = "event", event = "left_field" } } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:trigger{ range = { "spell" }, description = "destroy this card.", condition = function(g) return kit.self_ok(g, "equipped") and kit.check_cond(g, { t = "event", event = "destroyed" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
