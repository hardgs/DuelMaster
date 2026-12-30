-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(43834302, "Synchro Fellowship", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 2 monsters from your Deck to your hand (1 \"Junk Synchron\" and 1 monster that mentions \"Junk Warrior\" or \"Stardust Dragon\")", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "junk synchron" }, exclude = "deck" }, n = { min = 2, max = 2 } }, reveal = true }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
