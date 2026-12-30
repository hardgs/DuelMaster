-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55046718, "Vylon Component", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict piercing Battle Damage to your opponent.", condition = function(g) return kit.check_cond(g, { t = "attack" }) end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Vylon\" Spell Card from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vylon" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
