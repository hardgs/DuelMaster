-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(35622739, "Gem-Knight Quartz", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Gem-Knight\" monster from your GY to your hand, except \"Gem-Knight Quartz\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "gem-knight" }, exclude = "gem-knight quartz" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
