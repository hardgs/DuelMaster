-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16008155, "Reptilianne Servant", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy this card if there are face-up monsters on the field other than this card.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
