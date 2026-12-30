-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54351224, "Ritual Weapon", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 1500 ATK and DEF.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 1500, def = 0, dur = "permanent" }) end }
end)
