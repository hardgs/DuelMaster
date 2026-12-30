-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81994591, "Diamond Core of Koa'ki Meiru", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Add 1 \"Koa'ki Meiru\" card from your Deck to your hand, except \"Diamond Core of Koa'ki Meiru\".", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "koa'ki meiru" }, exclude = "diamond core of koa'ki meiru" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
