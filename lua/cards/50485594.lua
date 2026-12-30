-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50485594, "Rescue Hamster", function(c)
  c:ignition{ range = { "spell" }, description = "add 2 face-up Pendulum Monster Cards with the same name from your Extra Deck to your hand.", limit = { count = 1, per = "duel", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", faceUp = true, typeInc = "Pendulum", exclude = "extra deck" }, n = { min = 2, max = 2 } }, reveal = true }) end }
end)
