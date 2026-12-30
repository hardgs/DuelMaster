-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41201555, "Koa'ki Meiru Gravirose", function(c)
  c:trigger{ range = { "monster" }, description = "destroy this card unless you send 1 \"Iron Core of Koa'ki Meiru\" from your hand to the Graveyard or reveal 1 Plant-Type monster in you hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
