-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9102835, "Salamandra Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 700 ATK.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 700, def = 0, dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "you can destroy this card instead.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
