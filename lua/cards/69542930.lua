-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(69542930, "Dedication through Light and Darkness", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Dark Magician of Chaos\" from your hand, Deck, or Graveyard.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "DARK", names = { "dark magician of chaos" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
