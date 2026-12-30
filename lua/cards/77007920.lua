-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77007920, "Laser Cannon Armor", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 300 ATK/DEF.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 300, dur = "permanent" }) end }
end)
