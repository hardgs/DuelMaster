-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91949988, "Gaia Dragon, the Thunder Charger", function(c)
  c:ignition{ range = { "monster" }, description = "inflict piercing battle damage.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
