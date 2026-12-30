-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59185998, "Altergeist Pookuery", function(c)
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
