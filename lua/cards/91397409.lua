-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91397409, "Penguin Brave", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Penguin\" monster from your Deck in face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", faceUp = false, pos = "defense", names = { "penguin" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
