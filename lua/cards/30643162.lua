-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30643162, "Strike Slash", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict piercing battle damage to your opponent.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
