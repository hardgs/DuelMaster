-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43385557, "Magical Android", function(c)
  c:trigger{ range = { "monster" }, description = "Gain 600 LP for each Psychic-Type monster you currently control.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "heal", n = 600, who = "me" }) end }
end)
