-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3492538, "Insect Armor with Laser Cannon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 700 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 700, def = 0, dur = "permanent" }) end }
end)
