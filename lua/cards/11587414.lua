-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11587414, "The True Sun God", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"The Winged Dragon of Ra\" or 1 card that mentions it from your Deck to your hand, except \"The True Sun God\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", names = { "the winged dragon of ra" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
