-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39392286, "Harpie Perfumer", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Spell/Trap from your Deck to your hand that specifically lists the card \"Harpie Lady Sisters\" in its text.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "harpie lady sisters" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
