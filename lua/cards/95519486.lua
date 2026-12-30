-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95519486, "The Six Samurai - Zanji", function(c)
  c:trigger{ range = { "monster" }, description = "Destroy the monster this card attacked.", condition = function(g) return kit.self_ok(g, "attacker") and kit.check_cond(g, { t = "event", event = "battle_end" }) end, mandatory = true, event = "battle_end", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
