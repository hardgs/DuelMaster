-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31423101, "Divine Sword - Phoenix Blade", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 300 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "add this card to your hand.", condition = function(g) return kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) and kit.check_cond(g, { t = "phase", phase = "main1", who = "me" }) end, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
