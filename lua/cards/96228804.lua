-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96228804, "Regulus, the Prince of Endymion", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 Spell that mentions \"Regulus, the Prince of Endymion\" from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "regulus, the prince of endymion" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
