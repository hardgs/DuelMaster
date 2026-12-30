-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(79853073, "Cipher Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 2000 ATK and DEF during that damage calculation only.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 2000, def = 0, dur = "permanent" }) end }
end)
