-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83725008, "Jenis, Lightsworn Mender", function(c)
  c:trigger{ range = { "monster" }, description = "Inflict 500 damage to your opponent", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
