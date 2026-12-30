-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12501230, "Combat Wheel", function(c)
  c:trigger{ range = { "grave" }, description = "Destroy all monsters you control.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) end }
end)
