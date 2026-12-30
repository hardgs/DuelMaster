-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(33541430, "Flower Cardian Moonflowerviewing", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card, and if you do, show it, then, if it is a \"Flower Cardian\" monster", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "you can Special Summon it, ignoring its Summoning conditions, and it can attack directly this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
