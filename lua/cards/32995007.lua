-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32995007, "Celestial Wolf Lord, Blue Sirius", function(c)
  c:trigger{ range = { "grave" }, description = "it loses 2400 ATK.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "destroyed", "battle_destroyed" } }) end, event = { "destroyed", "battle_destroyed" }, target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "monster", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -2400, def = 0, dur = "end_turn" }) end }
end)
