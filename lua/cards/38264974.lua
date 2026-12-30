-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38264974, "Chimera the Illusion Beast", function(c)
  c:trigger{ range = { "monster" }, description = "also negate its effects.", condition = function(g) return kit.self_ok(g, "attacker") and kit.check_cond(g, { t = "event", event = "battle_end" }) end, event = "battle_end", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
