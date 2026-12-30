-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48032131, "D - Tactics", function(c)
  c:activate{ description = "You can banish 1 card from your opponent's hand (random), field, or GY.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
  c:activate{ description = "You can add 1 \"Destiny HERO\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "destiny hero" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
