-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61322713, "Shadow's Light", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 LIGHT monster from your Deck or Extra Deck with the same original Type and Level.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "me", filter = { where = "field", who = "me", kind = "monster", attribute = "DARK" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", attribute = "LIGHT" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
