-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11067666, "White Wing Magician", function(c)
  c:ignition{ range = { "spell" }, description = "negate that effect, then destroy this card.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
