-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1102515, "Dark Mimic LV3", function(c)
  c:trigger{ range = { "grave" }, description = "Draw 1 card, but if this card was Special Summoned by the effect of \"Dark Mimic LV1\"", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "battle_destroyed" }, reason = "battle" }) end, mandatory = true, event = "battle_destroyed", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
