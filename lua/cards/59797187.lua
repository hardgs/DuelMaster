-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59797187, "Gonogo", function(c)
  c:trigger{ range = { "monster" }, description = "Change that monster to face-down Defense Position.", condition = function(g) return kit.self_ok(g, "attacker") and kit.check_cond(g, { t = "event", event = "battle_end" }) end, mandatory = true, event = "battle_end", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "target" }, pos = "facedown" }) end }
end)
