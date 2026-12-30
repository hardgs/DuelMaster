-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90887783, "Draconnection", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 Dragon-Type monster with the same Level from your Deck to your hand, then shuffle the revealed monster into the Deck.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Dragon", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
