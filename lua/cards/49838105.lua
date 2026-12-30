-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49838105, "Sylvan Waterslide", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "send it to the Graveyard.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) end }
  c:trigger{ description = "send it to the Graveyard.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "draw", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "target" } }) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
