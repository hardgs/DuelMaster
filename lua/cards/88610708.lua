-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88610708, "Bashing Shield", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 1000 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1000, def = 0, dur = "permanent" }) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
