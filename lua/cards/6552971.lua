-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6552971, "A.I. Meet You", function(c)
  c:trigger{ description = "take 2300 damage if you did not Special Summon the revealed monster, or a monster with the same name, after you resolved this effect.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "phase_start", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "end", who = "me" }) end, mandatory = true, event = "phase_start", operation = function(g) kit.op(g, { op = "damage", n = 2300, who = "me" }) end }
end)
