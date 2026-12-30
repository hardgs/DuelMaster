-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70156997, "Spiritual Earth Art - Kurogane", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 4 or lower EARTH monster from your Graveyard, except the Tributed monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "EARTH", exclude = "the tributed monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
