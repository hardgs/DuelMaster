-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34611551, "Armed Dragon Flash", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 3 \"Armed Dragon\" monster from your Deck in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "armed dragon" }, level = 3 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
