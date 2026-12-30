-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62472614, "Pestilence", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Its ATK becomes 0.", operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 0 }) end }
  c:trigger{ description = "inflict 500 damage to the controller of the equipped monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "both" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "both" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
