-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59156966, "Golden Gearbox", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 500 ATK and 1500 DEF, until the End Phase.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 500, def = 1500, dur = "permanent" }) end }
end)
