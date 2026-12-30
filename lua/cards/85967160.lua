-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85967160, "Aromage Bergamot", function(c)
  c:ignition{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "lpCompare", op = ">" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 1000, def = 0, dur = "permanent" }) end }
end)
