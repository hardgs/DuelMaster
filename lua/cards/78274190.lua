-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(78274190, "Superheavy Samurai General Coral", function(c)
  c:ignition{ range = { "spell" }, description = "that monster can make a second attack in a row (even if this card leaves the field).", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "attack_twice", dur = "end_turn" }) end }
end)
