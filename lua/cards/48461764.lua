-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48461764, "Purple Poison Magician", function(c)
  c:ignition{ range = { "spell" }, description = "that monster gains 1200 ATK (until the end of the Damage Step)", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1200, def = 0, dur = "permanent" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:trigger{ range = { "grave" }, description = "destroy it.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" } }) end, event = "battle_destroyed", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "any", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
