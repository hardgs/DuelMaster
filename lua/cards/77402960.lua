-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(77402960, "Numeron Calling", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon up to 4 \"Numeron Gate\" Xyz Monsters with different names from your Extra Deck, but banish them during the End Phase", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "numeron gate" }, isXyz = true }, n = { min = 0, max = 4 } }, pos = "attack" }) end }
end)
