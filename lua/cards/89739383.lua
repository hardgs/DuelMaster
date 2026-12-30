-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89739383, "Spellbook of Secrets", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Spellbook\" card from your Deck to your hand, except \"Spellbook of Secrets\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "spellbook" }, exclude = "spellbook of secrets" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
