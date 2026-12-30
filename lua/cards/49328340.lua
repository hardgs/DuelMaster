-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(49328340, "Spiral Spear Strike", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "attack" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
