-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90880453, "Elfnotes: A Plea for Help", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict piercing battle damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "attack" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) kit.op(g, { op = "noBattleDamage", who = "me" }) end }
end)
