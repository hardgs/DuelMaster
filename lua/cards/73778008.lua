-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(73778008, "Rage of the Deep Sea", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 500 ATK and DEF for each Fish, Sea Serpent, or Aqua-Type monster in your Graveyard.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 500, def = 0, dur = "permanent" }) end }
end)
