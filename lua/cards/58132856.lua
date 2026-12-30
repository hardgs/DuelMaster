-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58132856, "Toy Magician", function(c)
  c:trigger{ range = { "monster" }, description = "Special Summon this card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "opponent" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
