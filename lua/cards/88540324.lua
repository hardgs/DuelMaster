-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(88540324, "Salamangreat Claw", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict piercing battle damage to your opponent.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
