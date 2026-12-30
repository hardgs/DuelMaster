-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54520292, "Koa'ki Meiru Ice", function(c)
  c:trigger{ range = { "monster" }, description = "destroy this card unless you send 1 \"Iron Core of Koa'ki Meiru\" from your hand to the Graveyard or reveal 1 Continuous Spell Card in your hand.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the Graveyard to destroy 1 Special Summoned monster on the field.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
