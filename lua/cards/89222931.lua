-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89222931, "Machine King Prototype", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 100 ATK and DEF for each Machine-Type monster on the field, except this card.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 100, def = 0, dur = "permanent" }) end }
end)
