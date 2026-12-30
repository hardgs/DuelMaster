-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96363153, "Tuning", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Synchron\" Tuner from your Deck to your hand", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "synchron" }, typeInc = "Tuner", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
