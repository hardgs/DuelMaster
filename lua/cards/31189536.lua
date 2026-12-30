-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31189536, "Vampire Awakening", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 \"Vampire\" monster from your Deck, but destroy it during the End Phase of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vampire" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
