-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13522325, "Spirit of Flames", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 300 ATK during your Battle Phase only.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 300, def = 0, dur = "permanent" }) end }
end)
