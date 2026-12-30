-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36974120, "Vouiburial, the Dragon Undertaker", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can destroy it.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
