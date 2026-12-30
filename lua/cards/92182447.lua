-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92182447, "Mischief of the Time Goddess", function(c)
  c:trigger{ description = "Send this card to the GY, also, immediately after this effect resolves, skip to the start of the Battle Phase of your next turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
