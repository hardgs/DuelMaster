-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48737767, "Marmiting Captain", function(c)
  c:trigger{ range = { "monster" }, description = "draw 1 card, then you can Special Summon it if it is a monster.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
