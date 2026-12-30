-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74976215, "Cross-Sword Beetle", function(c)
  c:ignition{ range = { "monster" }, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", pos = "defense", race = "Insect" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
