-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65424481, "Ekhajar, Descendant Dragon of the Ice Barrier", function(c)
  c:ignition{ range = { "monster" }, description = "You can banish 1 card from your opponent's hand (at random), field, or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = { where = "grave", who = "opponent", kind = "monster" }, n = { min = 1, max = 1 } } }) end }
end)
