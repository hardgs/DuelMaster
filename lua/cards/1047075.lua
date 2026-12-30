-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1047075, "Fighting Flame Swordsman", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Spell/Trap that mentions \"Flame Swordsman\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "flame swordsman" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
