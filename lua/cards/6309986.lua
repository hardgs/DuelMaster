-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6309986, "Five Star Twilight", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 5 monsters (1 \"Kuribah\", 1 \"Kuribee\", 1 \"Kuriboo\", 1 \"Kuribeh\", and 1 \"Kuriboh\") from your hand, Deck, and/or GY, but they cannot be Tributed for a Tribute Summon.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "kuribah" } }, n = { min = 5, max = 5 } }, pos = "attack" }) end }
end)
