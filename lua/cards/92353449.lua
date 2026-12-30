-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92353449, "Red-Eyes Insight", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Red-Eyes\" Spell/Trap Card from your Deck to your hand, except \"Red-Eyes Insight\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "red-eyes" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
