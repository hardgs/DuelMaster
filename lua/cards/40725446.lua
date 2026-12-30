-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40725446, "Arequus the Shining Mars Saint", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card (from your hand).", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "draw 1 card.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { where = "spelltrap", who = "me", kind = "spelltrap", faceUp = true } }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
