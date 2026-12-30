-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6602300, "Blaze Fenix, the Burning Bombardment Bird", function(c)
  c:ignition{ range = { "monster" }, description = "You can inflict 300 damage to your opponent for each card on the field.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "cannot_attack", dur = "permanent" }) end }
end)
