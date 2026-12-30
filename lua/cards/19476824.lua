-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19476824, "Metaphys Ragnarok", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 5 or higher \"Metaphys\" monster from your Deck, but banish it during the End Phase of the next turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "metaphys" }, levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
