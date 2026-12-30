-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(53860621, "Glowing Crossbow", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 500 ATK/DEF.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 500, dur = "permanent" }) end }
end)
