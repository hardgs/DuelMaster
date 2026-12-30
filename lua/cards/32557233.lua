-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32557233, "Rikka Tranquility", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Rikka\" monster from your GY in Defense Position, then, if you Tributed a monster when you activated this card, Special Summon 1 Plant monster from your GY in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", pos = "defense", race = "Plant", names = { "rikka" } }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
