-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6320631, "Koa'ki Meiru Boulder", function(c)
  c:ignition{ range = { "monster" }, description = "you can add 1 \"Iron Core of Koa'ki Meiru\" or 1 Level 4 or lower \"Koa'ki Meiru\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "iron core of koa'ki meiru" }, levelMax = 4, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
