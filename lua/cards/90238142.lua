-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90238142, "Harpie Channeler", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon 1 \"Harpie\" monster from your Deck in face-up Defense Position, except \"Harpie Channeler\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = true, pos = "defense", names = { "harpie" }, exclude = "harpie channeler" }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
