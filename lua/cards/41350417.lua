-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41350417, "Dark Magical Curtain", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can add 1 Spell/Trap that mentions \"Dark Magician\" from your Deck to your hand, except \"Dark Magical Curtain\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DARK", names = { "dark magician" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
