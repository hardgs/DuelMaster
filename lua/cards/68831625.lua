-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(68831625, "DoomZ Command \"D.O.O.M.D.U.R.G.\"", function(c)
  c:trigger{ description = "Inflict 500 damage to the controller of the equipped monster.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "standby", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
  c:continuous{ props = { "cannot_be_targeted" }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "Your opponent cannot target this card with card effects." }
end)
