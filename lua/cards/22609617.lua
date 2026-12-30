-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22609617, "Mataza the Zapper", function(c)
  c:ignition{ range = { "monster" }, description = "This card can make a second attack during each Battle Phase.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "attack_twice", dur = "permanent" }) end }
end)
