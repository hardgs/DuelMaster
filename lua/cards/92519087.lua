-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92519087, "Virtual World Kyubi - Shenshen", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your GY.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
