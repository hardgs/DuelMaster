-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23899727, "Mermail Abysslinde", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Mermail\" monster from your Deck, except \"Mermail Abysslinde\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "mermail" }, exclude = "mermail abysslinde" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
