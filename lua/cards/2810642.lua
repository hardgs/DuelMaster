-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2810642, "PSY-Framegear Beta", function(c)
  c:trigger{ range = { "monster" }, description = "and if you do, destroy the attacking monster, then end the Battle Phase.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = "attack_declared", who = "opponent" }) end, event = "attack_declared", operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
