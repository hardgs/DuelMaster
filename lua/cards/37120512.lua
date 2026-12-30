-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37120512, "Sword of Dark Destruction", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 400 ATK and loses 200 DEF.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 400, def = 0, dur = "permanent" }) end }
end)
