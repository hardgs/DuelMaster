-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26704411, "The Fabled Kokkator", function(c)
  c:trigger{ range = { "grave" }, description = "draw 1 card.", condition = function(g) return kit.self_ok(g, "by") and kit.check_cond(g, { t = "event", event = "battle_destroyed" }) end, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
