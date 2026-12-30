-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84845628, "Bird of Paradise Lost", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 100 ATK and DEF for each Tuner monster in your Graveyard.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 100, def = 0, dur = "permanent" }) end }
end)
