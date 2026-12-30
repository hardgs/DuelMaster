-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86039057, "Tasuke Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your Graveyard, then end the Battle Phase.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
