-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(80141055, "Bearblocker", function(c)
  c:trigger{ range = { "grave" }, description = "This card gains 800 ATK until the end of this turn.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "destroyed", who = "opponent" }) end, mandatory = true, event = "destroyed", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 800, def = 0, dur = "end_turn" }) end }
end)
