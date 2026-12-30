-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25171661, "Infernity Dwarf", function(c)
  c:ignition{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "hand", who = "me", op = "=", n = 0 }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
