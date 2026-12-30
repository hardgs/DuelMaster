-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25687946, "Melffy Footsteps", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add up to 4 \"Melffy\" monsters with different names from your Deck to your hand, then it becomes the End Phase of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "melffy" }, exclude = "deck" }, n = { min = 0, max = 4 } }, reveal = true }) end }
end)
