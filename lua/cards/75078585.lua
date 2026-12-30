-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(75078585, "Scramble Egg", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "You can Special Summon 1 \"Sonic Chick\" from your hand, Deck or GY.", condition = function(g) return kit.check_cond(g, { t = "event", event = "sent_to_grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "sonic chick" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
