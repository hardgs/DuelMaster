-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37534148, "Ribbon of Rebirth", function(c)
  c:trigger{ description = "Special Summon it from the Graveyard to your side of the field.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
