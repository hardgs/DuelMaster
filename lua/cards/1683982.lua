-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1683982, "Viper's Grudge", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon 1 Level 4 or lower Reptile monster from your Deck.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", race = "Reptile", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
