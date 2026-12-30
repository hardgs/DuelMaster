-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13857930, "Neo-Spacian Twinkle Moss", function(c)
  c:trigger{ range = { "monster" }, description = "draw 1 card.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared" }) end, mandatory = true, event = "attack_declared", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "negateAttack" }) end }
end)
