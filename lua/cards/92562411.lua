-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(92562411, "The World Legacy", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Cyberse Link Monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", race = "Cyberse", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
