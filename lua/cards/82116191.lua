-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82116191, "Gigantic Cephalotus", function(c)
  c:ignition{ range = { "monster" }, description = "This card gains 200 ATK each time a Plant-Type monster is sent from the field to the Graveyard.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 200, def = 0, dur = "permanent" }) end }
end)
