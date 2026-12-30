-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79757784, "Tamtam the Melodious Diva", function(c)
  c:trigger{ range = { "grave" }, description = "it loses 500 ATK, and if it does", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "sent_to_grave" } }) end, event = "sent_to_grave", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "melodious" } } }) end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = -500, def = 0, dur = "end_turn" }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
