-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54040221, "Royal Firestorm Guards", function(c)
  c:trigger{ range = { "monster" }, description = "draw 2 cards.", condition = function(g) return kit.self_ok(g, "card") and kit.check_cond(g, { t = "event", event = { "normal_summoned" } }) end, event = "normal_summoned", target = function(g) return kit.target(g, { t = "target", n = { min = 4, max = 4 }, where = "grave", who = "me", filter = { where = "grave", who = "me", kind = "monster", race = "Pyro" } }) end, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
