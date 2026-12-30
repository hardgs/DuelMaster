-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(36834155, "Photon Pirate", function(c)
  c:ignition{ range = { "monster" }, description = "this card gains 1000 ATK until the End Phase.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
