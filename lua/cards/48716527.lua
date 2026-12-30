-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48716527, "The Monarchs Erupt", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the effects of all face-up monsters on the field, while those monsters are face-up on the field, except Tribute Summoned monsters'.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
  c:trigger{ description = "send this card to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
