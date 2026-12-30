-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16968936, "Tactical Trainer of the Six Samurai", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster", names = { "six samurai" } }, n = { min = 6, max = 6 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
