-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76548531, "Gorgonic Umbral Horror", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "me", kind = "monster", names = { "umbral horror" } }, n = { min = 0, max = 0 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "umbral horror" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
