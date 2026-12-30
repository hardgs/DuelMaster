-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86221741, "Raidraptor - Ultimate Falcon", function(c)
  c:trigger{ range = { "monster" }, description = "inflict 1000 damage to your opponent.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) and kit.check_cond(g, { t = "control", who = "opponent", filter = { where = "field", who = "both", kind = "monster", faceUp = true }, n = { min = 0, max = 0 } }) end, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 1000, who = "opponent" }) end }
end)
