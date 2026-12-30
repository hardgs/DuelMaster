-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62623659, "Zexal Construction", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "and if you do, add 1 of the following cards from your Deck to your hand, then shuffle the revealed card into the Deck.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
